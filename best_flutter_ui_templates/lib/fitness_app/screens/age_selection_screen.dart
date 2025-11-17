import 'dart:ui';

import 'package:flutter/material.dart';

import '../../main.dart';
import '../fitness_app_theme.dart';
import '../models/profile_data.dart';
import 'weight_selection_screen.dart';

class AgeSelectionScreen extends StatefulWidget {
  final ProfileData profileData;

  const AgeSelectionScreen({Key? key, required this.profileData}) : super(key: key);

  @override
  _AgeSelectionScreenState createState() => _AgeSelectionScreenState();
}

class _AgeSelectionScreenState extends State<AgeSelectionScreen> {
  int _selectedAge = 28;
  final FixedExtentScrollController _scrollController =
      FixedExtentScrollController(initialItem: 28 - 18);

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
            _buildProgressBar(2),
            const SizedBox(height: 32),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Title
                  Text(
                    'How Old Are You?',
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
                  const SizedBox(height: 48),
                  // Selected age display
                  Text(
                    '$_selectedAge',
                    style: TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: FitnessAppTheme.fontName,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'years old',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white.withOpacity(0.65),
                      fontFamily: FitnessAppTheme.fontName,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Age picker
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
                        // Vertical picker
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
                                _selectedAge = index + 18;
                              });
                            },
                            childDelegate: ListWheelChildBuilderDelegate(
                              childCount: 63, // 18 to 80
                              builder: (context, index) {
                                final age = index + 18;
                                final isSelected = age == _selectedAge;
                                final diff = (age - _selectedAge).abs();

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
                                    '$age',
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
                        widget.profileData.age = _selectedAge;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WeightSelectionScreen(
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