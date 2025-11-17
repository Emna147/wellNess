class FoodItem {
  final String id;
  final String name;
  final int calories;
  final double servingSize;
  final String servingUnit;
  final double? protein;
  final double? carbs;
  final double? fat;
  final String? barcode;
  final bool isVerified;

  FoodItem({
    required this.id,
    required this.name,
    required this.calories,
    required this.servingSize,
    required this.servingUnit,
    this.protein,
    this.carbs,
    this.fat,
    this.barcode,
    this.isVerified = false,
  });

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      calories: json['calories'] ?? 0,
      servingSize: (json['servingSize'] ?? 1.0).toDouble(),
      servingUnit: json['servingUnit'] ?? 'serving',
      protein: json['protein']?.toDouble(),
      carbs: json['carbs']?.toDouble(),
      fat: json['fat']?.toDouble(),
      barcode: json['barcode'],
      isVerified: json['isVerified'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'calories': calories,
      'servingSize': servingSize,
      'servingUnit': servingUnit,
      'protein': protein,
      'carbs': carbs,
      'fat': fat,
      'barcode': barcode,
      'isVerified': isVerified,
    };
  }
}

class MealEntry {
  final String id;
  final String foodId;
  final String foodName;
  final int calories;
  final double servingAmount;
  final String servingUnit;
  final DateTime timestamp;
  final String mealType; // breakfast, lunch, dinner, snack

  MealEntry({
    required this.id,
    required this.foodId,
    required this.foodName,
    required this.calories,
    required this.servingAmount,
    required this.servingUnit,
    required this.timestamp,
    required this.mealType,
  });

  factory MealEntry.fromJson(Map<String, dynamic> json) {
    return MealEntry(
      id: json['id'] ?? '',
      foodId: json['foodId'] ?? '',
      foodName: json['foodName'] ?? '',
      calories: json['calories'] ?? 0,
      servingAmount: (json['servingAmount'] ?? 1.0).toDouble(),
      servingUnit: json['servingUnit'] ?? 'serving',
      timestamp: DateTime.parse(json['timestamp']),
      mealType: json['mealType'] ?? 'snack',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'foodId': foodId,
      'foodName': foodName,
      'calories': calories,
      'servingAmount': servingAmount,
      'servingUnit': servingUnit,
      'timestamp': timestamp.toIso8601String(),
      'mealType': mealType,
    };
  }
}
