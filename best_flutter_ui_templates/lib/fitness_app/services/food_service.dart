import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/food_item.dart';

class FoodService extends ChangeNotifier {
  List<FoodItem> _foodDatabase = [];
  List<MealEntry> _todayMeals = [];
  int _calorieGoal = 2000;
  int _totalCalories = 0;

  List<FoodItem> get foodDatabase => _foodDatabase;
  List<MealEntry> get todayMeals => _todayMeals;
  int get calorieGoal => _calorieGoal;
  int get totalCalories => _totalCalories;
  int get remainingCalories => _calorieGoal - _totalCalories;

  FoodService() {
    _initializeFoodDatabase();
    _loadTodayMeals();
  }

  void _initializeFoodDatabase() {
    // Sample food database - in production, this would come from an API
    _foodDatabase = [
      FoodItem(
        id: '1',
        name: 'Blueberries',
        calories: 42,
        servingSize: 1.0,
        servingUnit: 'cup',
        protein: 0.5,
        carbs: 11.0,
        fat: 0.2,
        isVerified: true,
      ),
      FoodItem(
        id: '2',
        name: 'Honey',
        calories: 21,
        servingSize: 1.0,
        servingUnit: 'teaspoon',
        protein: 0.0,
        carbs: 5.7,
        fat: 0.0,
        isVerified: true,
      ),
      FoodItem(
        id: '3',
        name: 'Tomato',
        calories: 22,
        servingSize: 1.0,
        servingUnit: 'medium',
        protein: 1.1,
        carbs: 4.8,
        fat: 0.2,
        isVerified: true,
      ),
      FoodItem(
        id: '4',
        name: 'Avocado',
        calories: 240,
        servingSize: 1.0,
        servingUnit: 'medium',
        protein: 3.0,
        carbs: 13.0,
        fat: 22.0,
        isVerified: true,
      ),
      FoodItem(
        id: '5',
        name: 'Chicken Breast',
        calories: 165,
        servingSize: 100.0,
        servingUnit: 'gram',
        protein: 31.0,
        carbs: 0.0,
        fat: 3.6,
        isVerified: true,
      ),
      FoodItem(
        id: '6',
        name: 'Brown Rice',
        calories: 216,
        servingSize: 1.0,
        servingUnit: 'cup',
        protein: 5.0,
        carbs: 45.0,
        fat: 1.8,
        isVerified: true,
      ),
      FoodItem(
        id: '7',
        name: 'Banana',
        calories: 105,
        servingSize: 1.0,
        servingUnit: 'medium',
        protein: 1.3,
        carbs: 27.0,
        fat: 0.4,
        isVerified: true,
      ),
      FoodItem(
        id: '8',
        name: 'Eggs',
        calories: 72,
        servingSize: 1.0,
        servingUnit: 'large',
        protein: 6.3,
        carbs: 0.4,
        fat: 4.8,
        isVerified: true,
      ),
      FoodItem(
        id: '9',
        name: 'Oatmeal',
        calories: 154,
        servingSize: 1.0,
        servingUnit: 'cup',
        protein: 6.0,
        carbs: 27.0,
        fat: 3.0,
        isVerified: true,
      ),
      FoodItem(
        id: '10',
        name: 'Greek Yogurt',
        calories: 100,
        servingSize: 1.0,
        servingUnit: 'cup',
        protein: 17.0,
        carbs: 6.0,
        fat: 0.4,
        isVerified: true,
      ),
    ];
  }

  Future<void> _loadTodayMeals() async {
    final prefs = await SharedPreferences.getInstance();
    final today = _getTodayKey();
    final mealsJson = prefs.getString('meals_$today');
    
    if (mealsJson != null) {
      final List<dynamic> decoded = json.decode(mealsJson);
      _todayMeals = decoded.map((m) => MealEntry.fromJson(m)).toList();
      _calculateTotalCalories();
    }
    notifyListeners();
  }

  Future<void> _saveTodayMeals() async {
    final prefs = await SharedPreferences.getInstance();
    final today = _getTodayKey();
    final mealsJson = json.encode(_todayMeals.map((m) => m.toJson()).toList());
    await prefs.setString('meals_$today', mealsJson);
  }

  String _getTodayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  void _calculateTotalCalories() {
    _totalCalories = _todayMeals.fold(0, (sum, meal) => sum + meal.calories);
  }

  Future<void> addMeal(FoodItem food, double servingAmount, String mealType) async {
    final calories = ((food.calories / food.servingSize) * servingAmount).round();
    
    final meal = MealEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      foodId: food.id,
      foodName: food.name,
      calories: calories,
      servingAmount: servingAmount,
      servingUnit: food.servingUnit,
      timestamp: DateTime.now(),
      mealType: mealType,
    );

    _todayMeals.add(meal);
    _calculateTotalCalories();
    await _saveTodayMeals();
    notifyListeners();
  }

  Future<void> removeMeal(String mealId) async {
    _todayMeals.removeWhere((meal) => meal.id == mealId);
    _calculateTotalCalories();
    await _saveTodayMeals();
    notifyListeners();
  }

  List<FoodItem> searchFood(String query) {
    if (query.isEmpty) return _foodDatabase;
    
    final lowerQuery = query.toLowerCase();
    return _foodDatabase
        .where((food) => food.name.toLowerCase().contains(lowerQuery))
        .toList();
  }

  List<MealEntry> getMealsByType(String mealType) {
    return _todayMeals.where((meal) => meal.mealType == mealType).toList();
  }

  int getCaloriesByMealType(String mealType) {
    return getMealsByType(mealType).fold(0, (sum, meal) => sum + meal.calories);
  }

  Future<void> updateCalorieGoal(int newGoal) async {
    _calorieGoal = newGoal;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('calorie_goal', newGoal);
    notifyListeners();
  }
}
