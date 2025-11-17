import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../main.dart';
import '../fitness_app_home_screen.dart';
import '../fitness_app_theme.dart';
import '../models/profile_data.dart';
import '../providers/auth_provider.dart';

class GoalSelectionScreen extends StatefulWidget {
  final ProfileData profileData;
  
  const GoalSelectionScreen({Key? key, required this.profileData}) : super(key: key);

  @override
  _GoalSelectionScreenState createState() => _GoalSelectionScreenState();
}

class _GoalSelectionScreenState extends State<GoalSelectionScreen> {
  String? _selectedGoal;
  bool _isLoading = false;

  final List<String> goals = [
    'Lose weight',
    'Gain weight',
    'Muscle Mass Gain',
    'Shape body',
    'Others',
  ];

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
            _buildProgressBar(5),
            const SizedBox(height: 32),
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      'What Is Your Goal?',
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
                      'Help us personalize your fitness journey',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.6),
                        fontFamily: FitnessAppTheme.fontName,
                      ),
                    ),
                    const SizedBox(height: 48),
                    // Goals list
                    ...goals.map((goal) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: _buildGoalOption(goal),
                      );
                    }).toList(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            // Continue button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: _buildContinueButton(
                text: _isLoading ? 'Saving Profile...' : 'Complete Setup',
                onPressed: (_selectedGoal != null && !_isLoading)
                    ? () {
                        widget.profileData.goal = _selectedGoal;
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

  Widget _buildGoalOption(String title) {
    final isSelected = _selectedGoal == title;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGoal = title;
        });
      },
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? HexColor('#E7F1A8')
                : Colors.white.withOpacity(0.2),
            width: isSelected ? 2 : 1.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? HexColor('#E7F1A8') : Colors.white,
                    width: 2,
                  ),
                  color: isSelected ? HexColor('#E7F1A8') : Colors.transparent,
                ),
                child: isSelected
                    ? Icon(
                        Icons.check,
                        size: 16,
                        color: HexColor('#364C84'),
                      )
                    : null,
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                  fontFamily: FitnessAppTheme.fontName,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveProfileAndNavigate() async {
    widget.profileData.goal = _selectedGoal;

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
                  text ?? 'Continue',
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
