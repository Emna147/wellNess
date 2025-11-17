import 'package:flutter/material.dart';

import '../../main.dart';
import '../fitness_app_home_screen.dart';
import '../fitness_app_theme.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.fastOutSlowIn,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessAppTheme.nearlyWhite,
      body: Stack(
        children: [
          FadeTransition(
            opacity: _animation,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(),
                  Text(
                    'Welcome to\nFitness Journey',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                      color: FitnessAppTheme.nearlyDarkBlue,
                      fontFamily: FitnessAppTheme.fontName,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Track your fitness goals, monitor your progress,\nand stay motivated on your wellness journey.',
                    style: TextStyle(
                      fontSize: 16,
                      color: FitnessAppTheme.grey,
                      height: 1.5,
                      fontFamily: FitnessAppTheme.fontName,
                    ),
                  ),
                  const SizedBox(height: 40),
                    Center(
                    child: Image.asset(
                      'assets/fitness_app/runner.png',
                      height: 300,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const Spacer(),
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        if (!_isLoading) {
                          setState(() => _isLoading = true);
                          Future.delayed(const Duration(seconds: 2), () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => FitnessAppHomeScreen(),
                              ),
                            );
                          });
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        height: 60,
                        margin: const EdgeInsets.only(bottom: 40),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              HexColor("#364C84"),
                              HexColor("#95B1EE"),
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: FitnessAppTheme.nearlyDarkBlue.withOpacity(0.3),
                              offset: const Offset(0, 8),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: Center(
                          child: _isLoading
                              ? const SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  'Get Started',
                                  style: TextStyle(
                                    color: FitnessAppTheme.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: FitnessAppTheme.fontName,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}