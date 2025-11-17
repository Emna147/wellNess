import 'dart:io';
import 'package:flutter/material.dart';
import '../fitness_app_theme.dart';
import 'package:provider/provider.dart';
import '../services/food_service.dart';

class MealAnalysisScreen extends StatefulWidget {
  final String imagePath;

  const MealAnalysisScreen({Key? key, required this.imagePath})
      : super(key: key);

  @override
  _MealAnalysisScreenState createState() => _MealAnalysisScreenState();
}

class _MealAnalysisScreenState extends State<MealAnalysisScreen> {
  bool _isAnalyzing = true;
  Map<String, dynamic>? _analysisResult;

  @override
  void initState() {
    super.initState();
    _analyzeMeal();
  }

  Future<void> _analyzeMeal() async {
    // Simulate AI analysis delay
    await Future.delayed(const Duration(seconds: 2));

    // Demo analysis result - In production, this would be from OCR/AI service
    setState(() {
      _analysisResult = {
        'meal_name': 'Beef and Broccoli with Rice',
        'total_calories': 485,
        'confidence': 0.92,
        'items': [
          {
            'name': 'Beef (lean)',
            'amount': '120g',
            'calories': 250,
            'protein': 26,
            'carbs': 0,
            'fat': 15,
          },
          {
            'name': 'Broccoli',
            'amount': '100g',
            'calories': 35,
            'protein': 3,
            'carbs': 7,
            'fat': 0,
          },
          {
            'name': 'Brown Rice',
            'amount': '150g',
            'calories': 165,
            'protein': 3,
            'carbs': 35,
            'fat': 1,
          },
          {
            'name': 'Sesame Seeds',
            'amount': '5g',
            'calories': 29,
            'protein': 1,
            'carbs': 1,
            'fat': 2,
          },
          {
            'name': 'Cooking Oil',
            'amount': '5ml',
            'calories': 6,
            'protein': 0,
            'carbs': 0,
            'fat': 1,
          },
        ],
        'macros': {
          'protein': 33,
          'carbs': 43,
          'fat': 19,
        },
      };
      _isAnalyzing = false;
    });
  }

  void _saveToLog() async {
    if (_analysisResult == null) return;

    final foodService = Provider.of<FoodService>(context, listen: false);
    
    // Add each detected item to the meal log
    for (var item in _analysisResult!['items']) {
      foodService.addMeal(
        item['name'],
        item['calories'],
        'breakfast',
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Added ${_analysisResult!['meal_name']} to your food log!',
          style: const TextStyle(fontFamily: FitnessAppTheme.fontName),
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );

    // Wait a moment to show the success message, then close
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessAppTheme.background,
      appBar: AppBar(
        backgroundColor: FitnessAppTheme.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: FitnessAppTheme.nearlyDarkBlue),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Meal Analysis',
          style: TextStyle(
            fontFamily: FitnessAppTheme.fontName,
            color: FitnessAppTheme.nearlyDarkBlue,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: _isAnalyzing ? _buildAnalyzingView() : _buildResultView(),
    );
  }

  Widget _buildAnalyzingView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Show selected image
          Container(
            width: MediaQuery.of(context).size.width * 0.8,
            height: 250,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: FitnessAppTheme.grey.withOpacity(0.3),
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(
                File(widget.imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 40),
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4A90E2)),
          ),
          const SizedBox(height: 24),
          Text(
            'Analyzing your meal...',
            style: TextStyle(
              fontFamily: FitnessAppTheme.fontName,
              color: FitnessAppTheme.nearlyDarkBlue,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Using AI to detect food items and calories',
            style: TextStyle(
              fontFamily: FitnessAppTheme.fontName,
              color: FitnessAppTheme.grey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultView() {
    if (_analysisResult == null) return const SizedBox();

    return SingleChildScrollView(
      child: Column(
        children: [
          // Image preview
          Container(
            width: double.infinity,
            height: 250,
            child: Image.file(
              File(widget.imagePath),
              fit: BoxFit.cover,
            ),
          ),
          
          // Results
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Meal name and confidence
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _analysisResult!['meal_name'],
                        style: TextStyle(
                          fontFamily: FitnessAppTheme.fontName,
                          color: FitnessAppTheme.nearlyDarkBlue,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${(_analysisResult!['confidence'] * 100).toInt()}% match',
                        style: TextStyle(
                          fontFamily: FitnessAppTheme.fontName,
                          color: Colors.green[700],
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Total calories card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        FitnessAppTheme.nearlyDarkBlue,
                        const Color(0xFF6F56E8),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: FitnessAppTheme.nearlyDarkBlue.withOpacity(0.3),
                        offset: const Offset(0, 4),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Total Calories',
                        style: TextStyle(
                          fontFamily: FitnessAppTheme.fontName,
                          color: FitnessAppTheme.white.withOpacity(0.8),
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_analysisResult!['total_calories']}',
                        style: TextStyle(
                          fontFamily: FitnessAppTheme.fontName,
                          color: FitnessAppTheme.white,
                          fontSize: 48,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'kcal',
                        style: TextStyle(
                          fontFamily: FitnessAppTheme.fontName,
                          color: FitnessAppTheme.white.withOpacity(0.8),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Macros breakdown
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: FitnessAppTheme.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: FitnessAppTheme.grey.withOpacity(0.2),
                        offset: const Offset(0, 2),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMacroItem(
                        'Protein',
                        '${_analysisResult!['macros']['protein']}g',
                        const Color(0xFFE91E63),
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: FitnessAppTheme.grey.withOpacity(0.3),
                      ),
                      _buildMacroItem(
                        'Carbs',
                        '${_analysisResult!['macros']['carbs']}g',
                        const Color(0xFF4A90E2),
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: FitnessAppTheme.grey.withOpacity(0.3),
                      ),
                      _buildMacroItem(
                        'Fat',
                        '${_analysisResult!['macros']['fat']}g',
                        const Color(0xFF26A69A),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Detected items
                Text(
                  'Detected Items',
                  style: TextStyle(
                    fontFamily: FitnessAppTheme.fontName,
                    color: FitnessAppTheme.nearlyDarkBlue,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),

                ...(_analysisResult!['items'] as List).map((item) {
                  return _buildFoodItem(item);
                }).toList(),

                const SizedBox(height: 24),

                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(
                            color: FitnessAppTheme.nearlyDarkBlue,
                            width: 2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            fontFamily: FitnessAppTheme.fontName,
                            color: FitnessAppTheme.nearlyDarkBlue,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _saveToLog,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: FitnessAppTheme.nearlyDarkBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Add to Log',
                          style: TextStyle(
                            fontFamily: FitnessAppTheme.fontName,
                            color: FitnessAppTheme.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMacroItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontFamily: FitnessAppTheme.fontName,
            color: color,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontFamily: FitnessAppTheme.fontName,
            color: FitnessAppTheme.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildFoodItem(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FitnessAppTheme.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: FitnessAppTheme.grey.withOpacity(0.2),
            offset: const Offset(0, 2),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: TextStyle(
                    fontFamily: FitnessAppTheme.fontName,
                    color: FitnessAppTheme.nearlyDarkBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item['amount'],
                  style: TextStyle(
                    fontFamily: FitnessAppTheme.fontName,
                    color: FitnessAppTheme.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${item['calories']} kcal',
                style: TextStyle(
                  fontFamily: FitnessAppTheme.fontName,
                  color: FitnessAppTheme.nearlyDarkBlue,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'P:${item['protein']}g C:${item['carbs']}g F:${item['fat']}g',
                style: TextStyle(
                  fontFamily: FitnessAppTheme.fontName,
                  color: FitnessAppTheme.grey,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
