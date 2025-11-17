import 'package:best_flutter_ui_templates/main.dart';
import 'package:best_flutter_ui_templates/fitness_app/services/water_tracking_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../fitness_app_theme.dart';

class GlassView extends StatelessWidget {
  final AnimationController? animationController;
  final Animation<double>? animation;

  const GlassView({Key? key, this.animationController, this.animation})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Consumer<WaterTrackingService>(
      builder: (context, waterService, child) {
        final glassesCount = (waterService.totalMl / 250).floor(); // 250ml per glass
        final isGoalMet = waterService.percentage >= 1.0;
        
        String message = isGoalMet
            ? 'Great job! You\'ve reached your daily goal of ${(waterService.goalMl / 1000).toStringAsFixed(1)}L'
            : 'Prepare your stomach for your next meal with ${glassesCount > 0 ? 'another' : 'one or two'} glass${glassesCount > 1 ? 'es' : ''} of water';
        
        return AnimatedBuilder(
          animation: animationController!,
          builder: (BuildContext context, Widget? child) {
            return FadeTransition(
              opacity: animation!,
              child: new Transform(
                transform: new Matrix4.translationValues(
                    0.0, 30 * (1.0 - animation!.value), 0.0),
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 24, right: 24, top: 0, bottom: 24),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Container(
                              decoration: BoxDecoration(
                                color: HexColor("#E7F1A8"),
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(8.0),
                                    bottomLeft: Radius.circular(8.0),
                                    bottomRight: Radius.circular(8.0),
                                    topRight: Radius.circular(8.0)),
                                // boxShadow: <BoxShadow>[
                                //   BoxShadow(
                                //       color: FitnessAppTheme.grey.withOpacity(0.2),
                                //       offset: Offset(1.1, 1.1),
                                //       blurRadius: 10.0),
                                // ],
                              ),
                              child: Column(
                                children: <Widget>[
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 68, bottom: 12, right: 16, top: 12),
                                    child: Text(
                                      message,
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                        fontFamily: FitnessAppTheme.fontName,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        letterSpacing: 0.0,
                                        color: FitnessAppTheme.nearlyDarkBlue
                                            .withOpacity(0.6),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            top: -12,
                            left: 0,
                            child: SizedBox(
                              width: 80,
                              height: 80,
                              child: Image.asset("assets/fitness_app/glass.png"),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
