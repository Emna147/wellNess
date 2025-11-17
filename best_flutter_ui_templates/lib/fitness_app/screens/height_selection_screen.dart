import 'dart:ui';

import 'package:flutter/material.dart';

import '../../main.dart';
import '../fitness_app_theme.dart';
import '../models/profile_data.dart';
import 'goal_selection_screen.dart';

class HeightSelectionScreen extends StatefulWidget {
  final ProfileData profileData;

  const HeightSelectionScreen({Key? key, required this.profileData}) : super(key: key);

  @override
  _HeightSelectionScreenState createState() => _HeightSelectionScreenState();
}

class _HeightSelectionScreenState extends State<HeightSelectionScreen> {
  late ScrollController _scrollController;
  int _selectedHeight = 170;
  final List<int> _heights = List.generate(41, (i) => 150 + i);

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.jumpTo((_selectedHeight - 150) * 50.0);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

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
            _buildProgressBar(4),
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
                      'What Is Your Height?',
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
                      'Help us track your progress accurately',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.6),
                        fontFamily: FitnessAppTheme.fontName,
                      ),
                    ),
                    const SizedBox(height: 64),
                    // Height display
                    Text(
                      '$_selectedHeight cm',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: HexColor('#E7F1A8'),
                        fontFamily: FitnessAppTheme.fontName,
                      ),
                    ),
                    const SizedBox(height: 48),
                    // Height picker
                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: HexColor('#E7F1A8'),
                            width: 2,
                          ),
                          bottom: BorderSide(
                            color: HexColor('#E7F1A8'),
                            width: 2,
                          ),
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Yellow highlight box for selected item
                          Container(
                            height: 50,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: HexColor('#E7F1A8'),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          // Scrollable height list
                          ListView.builder(
                            controller: _scrollController,
                            scrollDirection: Axis.horizontal,
                            itemCount: _heights.length,
                            itemBuilder: (context, index) {
                              final height = _heights[index];
                              final isSelected = height == _selectedHeight;
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedHeight = height;
                                  });
                                  _scrollController.animateTo(
                                    index * 50.0,
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                child: Container(
                                  width: 50,
                                  alignment: Alignment.center,
                                  child: Text(
                                    '$height',
                                    style: TextStyle(
                                      fontSize: isSelected ? 20 : 14,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.w400,
                                      color: isSelected
                                          ? HexColor('#E7F1A8')
                                          : Colors.white.withOpacity(0.5),
                                      fontFamily: FitnessAppTheme.fontName,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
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
                onPressed: () {
                  widget.profileData.height = _selectedHeight.toDouble();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GoalSelectionScreen(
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
}
