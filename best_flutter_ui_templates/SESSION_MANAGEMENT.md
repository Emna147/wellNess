# Session Management Documentation

## Overview
This document describes the comprehensive session management system implemented in the Fitness App. The system handles user authentication, token lifecycle, and automatic navigation based on session state and profile completion status.

## Architecture

### Components

1. **SessionManager** (`lib/fitness_app/utils/session_manager.dart`)
   - Utility class for managing authentication tokens and session data
   - Handles token storage, validation, and expiration
   - Provides methods for session lifecycle management

2. **AuthProvider** (`lib/fitness_app/providers/auth_provider.dart`)
   - State management for authentication
   - Integrates with SessionManager for token handling
   - Manages user profile data and authentication status

3. **SplashScreen** (`lib/fitness_app/screens/splash_screen.dart`)
   - Entry point for the application
   - Performs session validation on app startup
   - Routes users based on authentication and profile completion status

## Session Flow

### Application Startup

```
User Opens App
    ↓
SplashScreen loads
    ↓
Animated logo appears
    ↓
SessionManager.hasValidSession() checks:
    - Token exists?
    - Token not expired?
    ↓
├─ NO → Navigate to SignInScreen
│
└─ YES → Fetch user profile
         ↓
         Profile complete?
         ├─ YES → Navigate to HomeScreen
         └─ NO → Navigate to GenderSelectionScreen
```

### Login Flow

```
User enters credentials
    ↓
AuthProvider.login() validates
    ↓
Backend returns token + user data
    ↓
SessionManager.saveSession() stores:
    - auth_token
    - token_expiry (7 days from now)
    - user_id
    ↓
Check profile completion
    ↓
├─ Complete → Navigate to HomeScreen
└─ Incomplete → Navigate to GenderSelectionScreen
```

### Signup Flow

```
User creates account
    ↓
AuthProvider.signUp() registers user
    ↓
Backend returns token + user data
    ↓
SessionManager.saveSession() stores session
    ↓
Navigate to GenderSelectionScreen
(Profile setup flow begins)
```

### Profile Setup Flow

```
GenderSelectionScreen → AgeSelectionScreen → WeightSelectionScreen → 
HeightSelectionScreen → GoalSelectionScreen
                                                ↓
                                         Profile saved to backend
                                                ↓
                                         Navigate to HomeScreen
```

### Logout Flow

```
User clicks logout
    ↓
SessionManager.clearSession() removes:
    - auth_token
    - token_expiry
    - user_id
    ↓
ApiService.logout() clears token
    ↓
Navigate to SignInScreen
```

## Key Methods

### SessionManager

#### `saveSession({required String token, String? userId, Duration tokenLifetime})`
Saves authentication session with token and expiry time.
- Default token lifetime: 7 days
- Stores: token, expiry timestamp, user ID

#### `hasValidSession() → Future<bool>`
Checks if a valid, non-expired session exists.
- Returns `false` if no token exists
- Returns `false` if token is expired
- Automatically clears expired sessions

#### `getToken() → Future<String?>`
Retrieves the stored authentication token.

#### `clearSession()`
Removes all session data from storage.

#### `getSessionExpiry() → Future<DateTime?>`
Returns the session expiration date/time.

#### `isSessionExpiringSoon() → Future<bool>`
Checks if session expires within 1 day.

#### `getRemainingSessionTime() → Future<Duration?>`
Returns the remaining time until session expiry.

### AuthProvider

#### `checkSession() → Future<bool>`
Validates the current session:
1. Checks if token exists and is valid (via SessionManager)
2. Fetches user profile from backend to verify token
3. Returns `true` if session is valid and user data retrieved
4. Returns `false` and clears session if token is invalid

#### `isProfileComplete → bool`
Getter that checks if user profile has all required fields:
- gender
- age
- weight
- height
- goal

#### `login({required String email, required String password}) → Future<bool>`
Authenticates user with credentials:
1. Calls backend API
2. Saves token and user data
3. Returns `true` on success, `false` on failure

#### `signUp({required String email, required String password, ...}) → Future<bool>`
Registers new user account:
1. Creates account via backend API
2. Saves token and user data
3. Returns `true` on success, `false` on failure

#### `logout()`
Ends the current session:
1. Clears token from API service
2. Removes session data via SessionManager
3. Clears user state

#### `updateProfile(Map<String, dynamic> data) → Future<bool>`
Updates user profile information:
1. Sends profile data to backend
2. Refreshes local user data
3. Returns `true` on success

## Session Security

### Token Expiration
- Tokens expire after 7 days by default
- Expired tokens are automatically cleared on next session check
- Session validation occurs on:
  - App startup (SplashScreen)
  - API requests (via ApiService)

### Token Storage
- Tokens stored using SharedPreferences (local device storage)
- Separate storage for:
  - Authentication token
  - Expiry timestamp
  - User ID

### Automatic Cleanup
- Expired tokens are automatically removed
- Invalid tokens trigger session cleanup
- Failed profile fetch clears session data

## Navigation Logic

### SplashScreen Decision Tree

```dart
if (!hasValidSession) {
  // No token or expired token
  → Navigate to SignInScreen
} else {
  // Valid token exists
  try {
    fetchProfile()
    if (isProfileComplete) {
      → Navigate to HomeScreen
    } else {
      → Navigate to GenderSelectionScreen
    }
  } catch (error) {
    // Token invalid (401/403)
    clearSession()
    → Navigate to SignInScreen
  }
}
```

### Post-Login Navigation

```dart
if (loginSuccess) {
  if (authProvider.isProfileComplete) {
    → Navigate to HomeScreen
  } else {
    → Navigate to GenderSelectionScreen
  }
}
```

### Post-Signup Navigation

```dart
if (signUpSuccess) {
  // Always incomplete profile for new users
  → Navigate to GenderSelectionScreen
}
```

## Error Handling

### Network Errors
- Display user-friendly error messages
- Don't clear session on network failures
- Allow retry without re-authentication

### Authentication Errors (401/403)
- Clear session data
- Redirect to SignInScreen
- Display error message

### Token Expiration
- Silent cleanup of expired tokens
- Redirect to SignInScreen
- No error message (expected behavior)

## Testing Session Management

### Test Cases

1. **First Launch (No Session)**
   - Open app
   - Should show SplashScreen → SignInScreen

2. **Valid Session (Complete Profile)**
   - Login with valid credentials
   - Close app
   - Reopen app
   - Should show SplashScreen → HomeScreen

3. **Valid Session (Incomplete Profile)**
   - Login/Signup
   - Don't complete profile
   - Close app
   - Reopen app
   - Should show SplashScreen → GenderSelectionScreen

4. **Expired Token**
   - Login
   - Manually set token expiry to past date
   - Reopen app
   - Should show SplashScreen → SignInScreen

5. **Invalid Token**
   - Login
   - Manually corrupt token in storage
   - Reopen app
   - Should show SplashScreen → SignInScreen

6. **Logout**
   - Login
   - Click logout
   - Should navigate to SignInScreen
   - Reopen app
   - Should show SplashScreen → SignInScreen

## Configuration

### Token Lifetime
To change token expiry duration, modify the `tokenLifetime` parameter in `SessionManager.saveSession()`:

```dart
await SessionManager.saveSession(
  token: token,
  userId: userId,
  tokenLifetime: const Duration(days: 14), // 14 days instead of 7
);
```

### Session Expiry Warning
Check if session is expiring soon:

```dart
final isExpiringSoon = await SessionManager.isSessionExpiringSoon();
if (isExpiringSoon) {
  // Show "session expiring soon" notification
  // Optionally implement token refresh
}
```

## Future Enhancements

1. **Token Refresh**
   - Implement automatic token refresh when session expires soon
   - Add refresh token mechanism

2. **Biometric Authentication**
   - Store token securely with biometric protection
   - Quick re-authentication with fingerprint/face

3. **Multi-Device Session Management**
   - Track active sessions across devices
   - Allow user to revoke sessions remotely

4. **Session Analytics**
   - Track session duration
   - Monitor login patterns
   - Detect unusual activity

5. **Remember Me Option**
   - Extended session lifetime (30 days)
   - User preference for auto-login

## Files Modified/Created

### Created Files
- `lib/fitness_app/screens/splash_screen.dart` - Session validation screen
- `lib/fitness_app/utils/session_manager.dart` - Session utility class

### Modified Files
- `lib/main.dart` - Changed entry point to SplashScreen
- `lib/fitness_app/providers/auth_provider.dart` - Added session management methods
- `lib/fitness_app/screens/login_screen.dart` - Updated navigation logic
- `lib/fitness_app/screens/sign_up_screen.dart` - Uses session manager

## Dependencies

No additional dependencies required. Uses existing packages:
- `shared_preferences` - For local storage
- `provider` - For state management
- `flutter/material.dart` - For UI components
