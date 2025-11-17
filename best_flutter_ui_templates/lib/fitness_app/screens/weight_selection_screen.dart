import 'dart:ui';

import 'package:flutter/material.dart';

import '../../main.dart';
import '../fitness_app_theme.dart';
import '../models/profile_data.dart';
import 'height_selection_screen.dart';

class WeightSelectionScreen extends StatefulWidget {
  final ProfileData profileData;

  const WeightSelectionScreen({Key? key, required this.profileData}) : super(key: key);  @override
  _WeightSelectionScreenState createState() => _WeightSelectionScreenState();
}

class _WeightSelectionScreenState extends State<WeightSelectionScreen> {
  int _selectedWeight = 75;
  bool _isKg = true;
  final FixedExtentScrollController _scrollController =
      FixedExtentScrollController(initialItem: 75 - 30);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HexColor('#1a1a1a'),
      body: SafeArea(
        child: Column(
          children: [
            // Header with back and skip buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Row(
                      children: [
                        Icon(Icons.arrow_back, color: HexColor('#E7F1A8'), size: 24),
                        const SizedBox(width: 8),
                        Text(
                          'Back',
                          style: TextStyle(
                            color: HexColor('#E7F1A8'),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            fontFamily: FitnessAppTheme.fontName,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        '/home',
                        (route) => false,
                      );
                    },
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        color: HexColor('#E7F1A8'),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: FitnessAppTheme.fontName,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Progress bar
            _buildProgressBar(3),
            const SizedBox(height: 32),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Title
                  Text(
                    'What Is Your Weight?',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: FitnessAppTheme.fontName,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Subtitle
                  Text(
                    'Help us personalize your fitness experience',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.6),
                      fontFamily: FitnessAppTheme.fontName,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Unit toggle
                  Center(
                    child: Container(
                      height: 58,
                      width: 323,
                      decoration: BoxDecoration(
                        color: HexColor('#E7F1A8'),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _isKg = true;
                                });
                              },
                              child: Container(
                                alignment: Alignment.center,
                                child: Text(
                                  'kG',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: HexColor('#232323'),
                                    fontFamily: FitnessAppTheme.fontName,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            width: 2,
                            height: 40,
                            color: HexColor('#232323').withOpacity(0.3),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _isKg = false;
                                });
                              },
                              child: Container(
                                alignment: Alignment.center,
                                child: Text(
                                  'LB',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: HexColor('#232323'),
                                    fontFamily: FitnessAppTheme.fontName,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Selected weight display
                  Text(
                    '$_selectedWeight',
                    style: TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: FitnessAppTheme.fontName,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _isKg ? 'kg' : 'lb',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white.withOpacity(0.65),
                      fontFamily: FitnessAppTheme.fontName,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Weight picker
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Selection indicator
                        Container(
                          width: 87,
                          height: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 40),
                          decoration: BoxDecoration(
                            color: HexColor('#B3A0FF'),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        // Horizontal picker
                        SizedBox(
                          height: 400,
                          child: ListWheelScrollView.useDelegate(
                            controller: _scrollController,
                            itemExtent: 50,
                            perspective: 0.005,
                            diameterRatio: 1.2,
                            physics: const FixedExtentScrollPhysics(),
                            onSelectedItemChanged: (index) {
                              setState(() {
                                _selectedWeight = index + 30;
                              });
                            },
                            childDelegate: ListWheelChildBuilderDelegate(
                              childCount: 171, // 30 to 200
                              builder: (context, index) {
                                final weight = index + 30;
                                final isSelected = weight == _selectedWeight;
                                final diff = (weight - _selectedWeight).abs();

                                double opacity = 1.0;
                                double fontSize = 40;

                                if (diff == 1) {
                                  opacity = 0.65;
                                  fontSize = 35;
                                } else if (diff == 2) {
                                  opacity = 0.45;
                                  fontSize = 25;
                                } else if (diff > 2) {
                                  opacity = 0.25;
                                  fontSize = 20;
                                }

                                return Center(
                                  child: Text(
                                    '$weight',
                                    style: TextStyle(
                                      fontSize: fontSize,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.white.withOpacity(opacity),
                                      fontFamily: FitnessAppTheme.fontName,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Continue button
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: _buildContinueButton(
                      onPressed: () {
                        widget.profileData.weight = _selectedWeight.toDouble();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HeightSelectionScreen(
                              profileData: widget.profileData,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton({
    required VoidCallback onPressed,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                HexColor('#E7F1A8'),
                HexColor('#E7F1A8').withOpacity(0.8),
              ],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: HexColor('#E7F1A8'),
              width: 1.5,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              child: Center(
                child: Text(
                  'Continue',
                  style: TextStyle(
                    color: HexColor('#364C84'),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: FitnessAppTheme.fontName,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar(int currentStep) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        children: List.generate(5, (index) {
          return Expanded(
            child: Container(
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: index < currentStep
                    ? HexColor('#E7F1A8')
                    : Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
