import 'package:flutter/material.dart';
import 'dart:ui';
import '../fitness_app_theme.dart';
import '../../main.dart';
import 'login_screen.dart';
import 'sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({Key? key}) : super(key: key);

  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessAppTheme.white,
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  HexColor('#95B1EE'),
                  HexColor('#364C84'),
                ],
              ),
            ),
          ),
          // Content
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Welcome section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      Text(
                        'Welcome to',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withOpacity(0.9),
                          fontFamily: FitnessAppTheme.fontName,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Wellness',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: HexColor('#E7F1A8'),
                          fontFamily: FitnessAppTheme.fontName,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Your Personal Wellness Companion',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.7),
                          fontFamily: FitnessAppTheme.fontName,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 80),
                // Action buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      // Sign In button
                      _buildActionButton(
                        text: 'Log In',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
                        },
                        isPrimary: true,
                      ),
                      const SizedBox(height: 16),
                      // Sign Up button
                      _buildActionButton(
                        text: 'Sign Up',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignUpScreen(),
                            ),
                          );
                        },
                        isPrimary: false,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String text,
    required VoidCallback onPressed,
    required bool isPrimary,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            gradient: isPrimary
                ? LinearGradient(
                    colors: [
                      HexColor('#E7F1A8'),
                      HexColor('#E7F1A8').withOpacity(0.8),
                    ],
                  )
                : null,
            color: isPrimary ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: isPrimary ? HexColor('#E7F1A8') : Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              child: Center(
                child: Text(
                  text,
                  style: TextStyle(
                    color: isPrimary ? HexColor('#364C84') : Colors.white,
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
}