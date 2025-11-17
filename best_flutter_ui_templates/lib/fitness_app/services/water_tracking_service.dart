import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/water_intake.dart';

class WaterTrackingService extends ChangeNotifier {
  WaterIntake? _todayIntake;
  final int _defaultGoalMl = 2500; // ~85 oz

  WaterIntake? get todayIntake => _todayIntake;
  
  int get totalMl => _todayIntake?.totalMl ?? 0;
  int get goalMl => _todayIntake?.goalMl ?? _defaultGoalMl;
  int get totalOz => (totalMl / 29.5735).round();
  int get goalOz => (goalMl / 29.5735).round();
  double get percentage => totalMl / goalMl;
  int get glassesCount => (totalMl / 250).floor();
  
  WaterTrackingService() {
    _loadTodayIntake();
  }

  String _getTodayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  Future<void> _loadTodayIntake() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final today = _getTodayKey();
      final jsonString = prefs.getString('water_intake_$today');
      
      if (jsonString != null) {
        final json = jsonDecode(jsonString);
        _todayIntake = WaterIntake.fromJson(json);
      } else {
        _createTodayIntake();
      }
      notifyListeners();
    } catch (e) {
      print('Error loading water intake: $e');
      _createTodayIntake();
    }
  }

  void _createTodayIntake() {
    _todayIntake = WaterIntake(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      totalMl: 0,
      goalMl: _defaultGoalMl,
      entries: [],
    );
    _saveTodayIntake();
  }

  Future<void> _saveTodayIntake() async {
    if (_todayIntake == null) return;
    
    try {
      final prefs = await SharedPreferences.getInstance();
      final today = _getTodayKey();
      final jsonString = jsonEncode(_todayIntake!.toJson());
      await prefs.setString('water_intake_$today', jsonString);
    } catch (e) {
      print('Error saving water intake: $e');
    }
  }

  Future<void> addWater(int amountMl, String type) async {
    if (_todayIntake == null) {
      _createTodayIntake();
    }

    final entry = WaterEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      timestamp: DateTime.now(),
      amountMl: amountMl,
      type: type,
    );

    final newEntries = List<WaterEntry>.from(_todayIntake!.entries)..add(entry);
    final newTotal = _todayIntake!.totalMl + amountMl;

    _todayIntake = _todayIntake!.copyWith(
      totalMl: newTotal,
      entries: newEntries,
    );

    await _saveTodayIntake();
    notifyListeners();
  }

  Future<void> removeWater(int amountMl) async {
    if (_todayIntake == null || _todayIntake!.totalMl == 0) return;

    final newTotal = (_todayIntake!.totalMl - amountMl).clamp(0, 100000);

    // Remove last entry if exists or create a negative adjustment entry
    List<WaterEntry> newEntries = List<WaterEntry>.from(_todayIntake!.entries);
    if (newEntries.isNotEmpty) {
      newEntries.removeLast();
    }

    _todayIntake = _todayIntake!.copyWith(
      totalMl: newTotal,
      entries: newEntries,
    );

    await _saveTodayIntake();
    notifyListeners();
  }

  Future<void> updateGoal(int newGoalMl) async {
    if (_todayIntake == null) {
      _createTodayIntake();
    }

    _todayIntake = _todayIntake!.copyWith(goalMl: newGoalMl);
    await _saveTodayIntake();
    notifyListeners();
  }

  Future<void> reset() async {
    _createTodayIntake();
    notifyListeners();
  }
}
