import 'dart:ui';

import 'package:flutter/material.dart';

import '../../main.dart';
import '../fitness_app_theme.dart';
import '../models/profile_data.dart';
import 'age_selection_screen.dart';

class GenderSelectionScreen extends StatefulWidget {
  final ProfileData? profileData;
  
  const GenderSelectionScreen({Key? key, this.profileData}) : super(key: key);

  @override
  _GenderSelectionScreenState createState() => _GenderSelectionScreenState();
}

class _GenderSelectionScreenState extends State<GenderSelectionScreen> {
  String? _selectedGender;
  late ProfileData _profileData;

  @override
  void initState() {
    super.initState();
    _profileData = widget.profileData ?? ProfileData();
    _selectedGender = _profileData.gender;
  }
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
            _buildProgressBar(1),
            const SizedBox(height: 32),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Title
                    Text(
                      "What's Your Gender?",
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
                    const SizedBox(height: 64),
                    // Gender buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildGenderButton(
                          icon: Icons.male,
                          label: 'Male',
                          value: 'male',
                          isSelected: _selectedGender == 'male',
                        ),
                        _buildGenderButton(
                          icon: Icons.female,
                          label: 'Female',
                          value: 'female',
                          isSelected: _selectedGender == 'female',
                        ),
                      ],
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.15),
                  ],
                ),
              ),
            ),
            // Continue button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: _buildContinueButton(
                onPressed: _selectedGender != null
                    ? () {
                        _profileData.gender = _selectedGender;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AgeSelectionScreen(
                              profileData: _profileData,
                            ),
                          ),
                        );
                      }
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGenderButton({
    required IconData icon,
    required String label,
    required String value,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGender = value;
        });
      },
      child: Container(
        width: 120,
        height: 140,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    HexColor('#E7F1A8').withOpacity(0.8),
                    HexColor('#E7F1A8').withOpacity(0.6),
                  ],
                )
              : null,
          color: isSelected ? null : Colors.white.withOpacity(0.05),
          border: Border.all(
            color: isSelected
                ? HexColor('#E7F1A8')
                : Colors.white.withOpacity(0.2),
            width: isSelected ? 2.5 : 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? HexColor('#364C84') : Colors.white,
              size: 48,
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? HexColor('#364C84') : Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: FitnessAppTheme.fontName,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton({
    required VoidCallback? onPressed,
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
                    color: onPressed != null
                        ? HexColor('#364C84')
                        : Colors.grey[600],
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
}
