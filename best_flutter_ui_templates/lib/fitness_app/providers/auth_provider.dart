import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../utils/session_manager.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _user;

  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get user => _user;
  bool get isAuthenticated => _apiService.isAuthenticated();
  
  // Check if user profile is complete
  bool get isProfileComplete {
    if (_user == null) return false;
    
    // Check if all required profile fields are present
    // The backend returns user data with profile fields at the top level
    return _user!['gender'] != null &&
           _user!['age'] != null &&
           _user!['weight'] != null &&
           _user!['height'] != null &&
           _user!['goal'] != null;
  }

  AuthProvider() {
    _loadToken();
  }

  Future<void> _loadToken() async {
    final token = await SessionManager.getToken();
    final hasValidSession = await SessionManager.hasValidSession();
    
    if (token != null && hasValidSession) {
      _apiService.setToken(token);
      // Fetch profile silently during initialization
      try {
        await fetchProfile();
      } catch (e) {
        // If token is invalid, clear it
        await SessionManager.clearSession();
        _apiService.logout();
      }
    } else if (token != null) {
      // Token exists but is expired
      await SessionManager.clearSession();
      _apiService.logout();
    }
  }
  
  // Check if session is valid and return authentication status
  Future<bool> checkSession() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final hasValidSession = await SessionManager.hasValidSession();
      
      if (!hasValidSession) {
        _isLoading = false;
        notifyListeners();
        return false;
      }
      
      final token = await SessionManager.getToken();
      if (token == null) {
        _isLoading = false;
        notifyListeners();
        return false;
      }
      
      _apiService.setToken(token);
      
      // Try to fetch profile to validate token
      await fetchProfile();
      
      _isLoading = false;
      notifyListeners();
      return _user != null;
    } catch (e) {
      // Token is invalid, clear it
      await SessionManager.clearSession();
      _apiService.logout();
      _user = null;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> _saveToken(String token) async {
    await SessionManager.saveSession(
      token: token,
      userId: _user?['_id'],
    );
  }

  Future<void> _removeToken() async {
    await SessionManager.clearSession();
  }

  Future<bool> signUp({
    required String email,
    required String password,
    String? fullName,
    String? phoneNumber,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _apiService.signUp(
        email: email,
        password: password,
        fullName: fullName,
        phoneNumber: phoneNumber,
      );

      _user = result['user'];
      await _saveToken(result['token']);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _apiService.login(
        email: email,
        password: password,
      );

      _user = result['user'];
      await _saveToken(result['token']);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      // Extract the actual error message
      String errorMessage = e.toString();
      if (errorMessage.contains('Exception:')) {
        errorMessage = errorMessage.replaceAll('Exception:', '').trim();
      }
      _error = errorMessage;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _apiService.logout();
    await _removeToken();
    _user = null;
    notifyListeners();
  }

  Future<void> fetchProfile() async {
    try {
      _user = await _apiService.getProfile();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<bool> updateProfile(Map<String, dynamic> data) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.updateProfile(
        fullName: data['fullName'],
        phoneNumber: data['phoneNumber'],
        gender: data['gender'],
        age: data['age'],
        weight: data['weight'],
        height: data['height'],
        goal: data['goal'],
        activityLevel: data['activityLevel'],
      );

      await fetchProfile();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
