import 'package:flutter/material.dart';

import '../services/api_service.dart';

class WorkoutProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  bool _isLoading = false;
  String? _error;
  List<dynamic> _workouts = [];
  Map<String, dynamic>? _stats;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<dynamic> get workouts => _workouts;
  Map<String, dynamic>? get stats => _stats;

  Future<void> fetchWorkouts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _workouts = await _apiService.getWorkouts();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchWorkoutStats() async {
    try {
      _stats = await _apiService.getWorkoutStats();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<bool> createWorkout({
    required String name,
    String? description,
    int? duration,
    int? calories,
    List<String>? exercises,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.createWorkout(
        name: name,
        description: description,
        duration: duration,
        calories: calories,
        exercises: exercises,
      );

      await fetchWorkouts();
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

  Future<bool> updateWorkout({
    required String workoutId,
    String? name,
    String? description,
    int? duration,
    int? calories,
    List<String>? exercises,
    bool? completed,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.updateWorkout(
        workoutId: workoutId,
        name: name,
        description: description,
        duration: duration,
        calories: calories,
        exercises: exercises,
        completed: completed,
      );

      await fetchWorkouts();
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

  Future<bool> deleteWorkout(String workoutId) async {
    try {
      await _apiService.deleteWorkout(workoutId);
      await fetchWorkouts();
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
