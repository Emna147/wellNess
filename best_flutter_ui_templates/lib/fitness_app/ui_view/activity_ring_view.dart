import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../main.dart';
import '../fitness_app_theme.dart';
import '../screens/activity_details_screen.dart';

class ActivityRingView extends StatelessWidget {
  final AnimationController? animationController;
  final Animation<double>? animation;

  const ActivityRingView({
    Key? key,
    this.animationController,
    this.animation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController!,
      builder: (BuildContext context, Widget? child) {
        return FadeTransition(
          opacity: animation!,
          child: Transform(
            transform: Matrix4.translationValues(
                0.0, 30 * (1.0 - animation!.value), 0.0),
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 24, right: 24, top: 16, bottom: 18),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ActivityDetailsScreen(),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: FitnessAppTheme.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8.0),
                      bottomLeft: Radius.circular(8.0),
                      bottomRight: Radius.circular(8.0),
                      topRight: Radius.circular(68.0),
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: FitnessAppTheme.grey.withOpacity(0.2),
                        offset: Offset(1.1, 1.1),
                        blurRadius: 10.0,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 16, right: 16, top: 16, bottom: 16),
                    child: Row(
                      children: <Widget>[
                        // Left side - Activity Rings
                        Expanded(
                          flex: 1,
                          child: Center(
                            child: Stack(
                              alignment: Alignment.center,
                              children: <Widget>[
                                // Outer ring (Steps - Light Green)
                                CustomPaint(
                                  painter: ActivityRingPainter(
                                    progress: (8247 / 10000) * animation!.value,
                                    strokeWidth: 8,
                                    ringColor: HexColor('#E7F1A8'),
                                    backgroundColor:
                                        HexColor('#E7F1A8').withOpacity(0.2),
                                  ),
                                  child: SizedBox(
                                    width: 120,
                                    height: 120,
                                  ),
                                ),
                                // Middle ring (Calories - Light Blue)
                                CustomPaint(
                                  painter: ActivityRingPainter(
                                    progress: (420 / 500) * animation!.value,
                                    strokeWidth: 8,
                                    ringColor: HexColor('#95B1EE'),
                                    backgroundColor:
                                        HexColor('#95B1EE').withOpacity(0.2),
                                    radius: 35,
                                  ),
                                  child: SizedBox(
                                    width: 100,
                                    height: 100,
                                  ),
                                ),
                                // Inner ring (Duration - Dark Blue)
                                CustomPaint(
                                  painter: ActivityRingPainter(
                                    progress: (35 / 45) * animation!.value,
                                    strokeWidth: 8,
                                    ringColor: HexColor('#364C84'),
                                    backgroundColor:
                                        HexColor('#364C84').withOpacity(0.2),
                                    radius: 25,
                                  ),
                                  child: SizedBox(
                                    width: 80,
                                    height: 80,
                                  ),
                                ),
                                // Center dot
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: HexColor('#E7F1A8'),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 24),
                        // Right side - Stats
                        Expanded(
                          flex: 1,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              _buildStatRow(
                                icon: '🏃',
                                label: 'Steps',
                                value: '${(8247 * animation!.value).toInt()}',
                                maxValue: '/ 10,000 steps',
                                dotColor: HexColor('#E7F1A8'),
                              ),
                              SizedBox(height: 16),
                              _buildStatRow(
                                icon: '🔥',
                                label: 'Calories',
                                value: '${(420 * animation!.value).toInt()}',
                                maxValue: '/ 500 kcal',
                                dotColor: HexColor('#95B1EE'),
                              ),
                              SizedBox(height: 16),
                              _buildStatRow(
                                icon: '⏱️',
                                label: 'Workout Duration',
                                value: '${(35 * animation!.value).toInt()}',
                                maxValue: '/ 45 min',
                                dotColor: HexColor('#364C84'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatRow({
    required String icon,
    required String label,
    required String value,
    required String maxValue,
    required Color dotColor,
  }) {
    return Row(
      children: <Widget>[
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                label,
                style: TextStyle(
                  fontFamily: FitnessAppTheme.fontName,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: FitnessAppTheme.grey.withOpacity(0.7),
                ),
              ),
              SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  text: value,
                  style: TextStyle(
                    fontFamily: FitnessAppTheme.fontName,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: FitnessAppTheme.darkText,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: maxValue,
                      style: TextStyle(
                        fontFamily: FitnessAppTheme.fontName,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: FitnessAppTheme.grey.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ActivityRingPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color ringColor;
  final Color backgroundColor;
  final double radius;

  ActivityRingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.ringColor,
    required this.backgroundColor,
    this.radius = 45,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final actualRadius = radius;

    // Draw background ring
    final bgPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, actualRadius, bgPaint);

    // Draw progress ring
    final progressPaint = Paint()
      ..color = ringColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Progress arc (360 degrees * progress)
    final sweepAngle = (2 * math.pi) * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: actualRadius),
      -math.pi / 2, // Start from top
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(ActivityRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
