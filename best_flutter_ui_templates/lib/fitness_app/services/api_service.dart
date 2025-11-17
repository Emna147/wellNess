import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  // Change this to your backend URL
  // For Android emulator: http://10.0.2.2:3000
  // For iOS simulator: http://localhost:3000
  // For physical device: http://YOUR_PC_IP:3000
  static const String baseUrl = 'http://192.168.100.40:3000';
  
  String? _token;

  void setToken(String token) {
    _token = token;
  }

  String? getToken() {
    return _token;
  }

  // ========== Authentication ==========

  Future<Map<String, dynamic>> signUp({
    required String email,
    required String password,
    String? fullName,
    String? phoneNumber,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/signup'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
          'fullName': fullName,
          'phoneNumber': phoneNumber,
        }),
      );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        _token = data['token'];
        return data;
      } else {
        throw Exception(jsonDecode(response.body)['message'] ?? 'Sign up failed');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        _token = data['token'];
        return data;
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['message'] ?? 'Login failed');
      }
    } catch (e) {
      if (e.toString().contains('Exception:')) {
        rethrow;
      }
      throw Exception('Network error: $e');
    }
  }

  // ========== User Profile ==========

  Future<Map<String, dynamic>> getProfile() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/user/profile'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to get profile');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> updateProfile({
    String? fullName,
    String? phoneNumber,
    DateTime? dateOfBirth,
    String? gender,
    int? age,
    double? weight,
    double? height,
    String? goal,
    String? activityLevel,
  }) async {
    try {
      final body = <String, dynamic>{};
      if (fullName != null) body['fullName'] = fullName;
      if (phoneNumber != null) body['phoneNumber'] = phoneNumber;
      if (dateOfBirth != null) body['dateOfBirth'] = dateOfBirth.toIso8601String();
      if (gender != null) body['gender'] = gender;
      if (age != null) body['age'] = age;
      if (weight != null) body['weight'] = weight;
      if (height != null) body['height'] = height;
      if (goal != null) body['goal'] = goal;
      if (activityLevel != null) body['activityLevel'] = activityLevel;

      final response = await http.put(
        Uri.parse('$baseUrl/user/profile'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to update profile');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> deleteProfile() async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/user/profile'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        _token = null;
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to delete profile');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // ========== Workouts ==========

  Future<Map<String, dynamic>> createWorkout({
    required String name,
    String? description,
    int? duration,
    int? calories,
    DateTime? date,
    List<String>? exercises,
  }) async {
    try {
      final body = <String, dynamic>{'name': name};
      if (description != null) body['description'] = description;
      if (duration != null) body['duration'] = duration;
      if (calories != null) body['calories'] = calories;
      if (date != null) body['date'] = date.toIso8601String();
      if (exercises != null) body['exercises'] = exercises;

      final response = await http.post(
        Uri.parse('$baseUrl/workout'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to create workout');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<List<dynamic>> getWorkouts() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/workout'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to get workouts');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> getWorkoutById(String workoutId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/workout/$workoutId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to get workout');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> updateWorkout({
    required String workoutId,
    String? name,
    String? description,
    int? duration,
    int? calories,
    DateTime? date,
    List<String>? exercises,
    bool? completed,
  }) async {
    try {
      final body = <String, dynamic>{};
      if (name != null) body['name'] = name;
      if (description != null) body['description'] = description;
      if (duration != null) body['duration'] = duration;
      if (calories != null) body['calories'] = calories;
      if (date != null) body['date'] = date.toIso8601String();
      if (exercises != null) body['exercises'] = exercises;
      if (completed != null) body['completed'] = completed;

      final response = await http.put(
        Uri.parse('$baseUrl/workout/$workoutId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to update workout');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> deleteWorkout(String workoutId) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/workout/$workoutId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to delete workout');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> getWorkoutStats() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/workout/stats'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to get workout stats');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // ========== Helpers ==========

  bool isAuthenticated() {
    return _token != null && _token!.isNotEmpty;
  }

  void logout() {
    _token = null;
  }
}
