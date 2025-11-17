import 'package:shared_preferences/shared_preferences.dart';

/// Session Manager - Handles authentication session lifecycle
/// 
/// This class manages:
/// - Token storage and retrieval
/// - Session validation
/// - Session expiration checking
/// - Automatic cleanup
class SessionManager {
  static const String _tokenKey = 'auth_token';
  static const String _tokenExpiryKey = 'token_expiry';
  static const String _userIdKey = 'user_id';

  /// Save authentication session data
  static Future<void> saveSession({
    required String token,
    String? userId,
    Duration tokenLifetime = const Duration(days: 7),
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final expiryTime = DateTime.now().add(tokenLifetime).millisecondsSinceEpoch;

    await prefs.setString(_tokenKey, token);
    await prefs.setInt(_tokenExpiryKey, expiryTime);
    if (userId != null) {
      await prefs.setString(_userIdKey, userId);
    }
  }

  /// Retrieve the stored authentication token
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  /// Check if a valid session exists
  static Future<bool> hasValidSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);
    final expiryTime = prefs.getInt(_tokenExpiryKey);

    if (token == null || expiryTime == null) {
      return false;
    }

    // Check if token has expired
    final now = DateTime.now().millisecondsSinceEpoch;
    if (now >= expiryTime) {
      // Token expired, clear session
      await clearSession();
      return false;
    }

    return true;
  }

  /// Get session expiry time
  static Future<DateTime?> getSessionExpiry() async {
    final prefs = await SharedPreferences.getInstance();
    final expiryTime = prefs.getInt(_tokenExpiryKey);
    
    if (expiryTime == null) return null;
    
    return DateTime.fromMillisecondsSinceEpoch(expiryTime);
  }

  /// Check if session is expiring soon (within 1 day)
  static Future<bool> isSessionExpiringSoon() async {
    final expiry = await getSessionExpiry();
    if (expiry == null) return false;

    final now = DateTime.now();
    final difference = expiry.difference(now);

    return difference.inDays < 1;
  }

  /// Clear all session data
  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_tokenExpiryKey);
    await prefs.remove(_userIdKey);
  }

  /// Get stored user ID
  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userIdKey);
  }

  /// Update token expiry time (useful for token refresh)
  static Future<void> refreshSessionExpiry({
    Duration tokenLifetime = const Duration(days: 7),
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final expiryTime = DateTime.now().add(tokenLifetime).millisecondsSinceEpoch;
    await prefs.setInt(_tokenExpiryKey, expiryTime);
  }

  /// Get remaining session time
  static Future<Duration?> getRemainingSessionTime() async {
    final expiry = await getSessionExpiry();
    if (expiry == null) return null;

    final now = DateTime.now();
    final remaining = expiry.difference(now);

    return remaining.isNegative ? Duration.zero : remaining;
  }
}
