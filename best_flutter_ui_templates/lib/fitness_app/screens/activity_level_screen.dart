import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../main.dart';
import '../fitness_app_home_screen.dart';
import '../fitness_app_theme.dart';
import '../models/profile_data.dart';
import '../providers/auth_provider.dart';

class ActivityLevelScreen extends StatefulWidget {
  final ProfileData profileData;

  const ActivityLevelScreen({Key? key, required this.profileData}) : super(key: key);

  @override
  _ActivityLevelScreenState createState() => _ActivityLevelScreenState();
}

class _ActivityLevelScreenState extends State<ActivityLevelScreen> {
  String? _selectedLevel;
  bool _isLoading = false;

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
                    onTap: _isLoading ? null : () => _saveProfileAndNavigate(skipActivity: true),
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
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Title
                    Text(
                      'Physical Activity Level',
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
                      'Choose your current fitness level',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.6),
                        fontFamily: FitnessAppTheme.fontName,
                      ),
                    ),
                    const SizedBox(height: 64),
                    // Activity level buttons
                    _buildActivityButton(
                      label: 'Beginner',
                      description: 'Little or no exercise',
                      value: 'beginner',
                      isSelected: _selectedLevel == 'beginner',
                    ),
                    const SizedBox(height: 20),
                    _buildActivityButton(
                      label: 'Intermediate',
                      description: 'Exercise 3-5 days per week',
                      value: 'intermediate',
                      isSelected: _selectedLevel == 'intermediate',
                    ),
                    const SizedBox(height: 20),
                    _buildActivityButton(
                      label: 'Advanced',
                      description: 'Exercise 6-7 days per week',
                      value: 'advanced',
                      isSelected: _selectedLevel == 'advanced',
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                  ],
                ),
              ),
            ),
            // Continue button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: _buildContinueButton(
                text: _isLoading ? 'Saving Profile...' : 'Continue',
                onPressed: (_selectedLevel != null && !_isLoading)
                    ? () {
                        widget.profileData.activityLevel = _selectedLevel;
                        _saveProfileAndNavigate();
                      }
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveProfileAndNavigate({bool skipActivity = false}) async {
    if (!skipActivity && _selectedLevel != null) {
      widget.profileData.activityLevel = _selectedLevel;
    }

    setState(() => _isLoading = true);

    try {
      // Save profile to backend
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final success = await authProvider.updateProfile(widget.profileData.toJson());

      if (mounted) {
        if (success) {
          // Navigate to home screen
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => FitnessAppHomeScreen(),
            ),
            (route) => false,
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(authProvider.error ?? 'Failed to save profile')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Network error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildActivityButton({
    required String label,
    required String description,
    required String value,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedLevel = value;
        });
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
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
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected ? HexColor('#364C84') : Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFamily: FitnessAppTheme.fontName,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              style: TextStyle(
                color: isSelected
                    ? HexColor('#364C84').withOpacity(0.7)
                    : Colors.white.withOpacity(0.5),
                fontSize: 14,
                fontFamily: FitnessAppTheme.fontName,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton({
    String? text,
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
                  text ?? 'Complete Setup',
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
        children: List.generate(7, (index) {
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
