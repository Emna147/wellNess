import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../main.dart';
import '../fitness_app_theme.dart';

class ActivityDetailsScreen extends StatefulWidget {
  const ActivityDetailsScreen({Key? key}) : super(key: key);

  @override
  _ActivityDetailsScreenState createState() => _ActivityDetailsScreenState();
}

class _ActivityDetailsScreenState extends State<ActivityDetailsScreen>
    with TickerProviderStateMixin {
  AnimationController? animationController;
  DateTime selectedDate = DateTime.now();
  int currentWeekOffset = 0;

  // Static data for now
  final Map<String, dynamic> activityData = {
    'steps': 8247, 
    'stepsGoal': 10000,
    'calories': 420,
    'caloriesGoal': 500,
    'duration': 35,
    'durationGoal': 45,
    'distance': 0.45,
  };

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    animationController?.forward();
  }

  @override
  void dispose() {
    animationController?.dispose();
    super.dispose();
  }

  List<DateTime> getWeekDates() {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday % 7));
    final offsetStart = weekStart.add(Duration(days: currentWeekOffset * 7));

    return List.generate(7, (index) => offsetStart.add(Duration(days: index)));
  }

  String getWeekRange() {
    final dates = getWeekDates();
    final start = dates.first;
    final end = dates.last;
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];

    return '${months[start.month - 1]} ${start.day} - ${months[end.month - 1]} ${end.day}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessAppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildWeekCalendar(),
                    _buildMainContent(),
                    _buildInfoCard(),
                    _buildChartsSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: FitnessAppTheme.white,
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: FitnessAppTheme.grey.withOpacity(0.2),
            offset: const Offset(0, 2),
            blurRadius: 8.0,
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back, color: FitnessAppTheme.darkText),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              'Activity Details',
              style: TextStyle(
                color: FitnessAppTheme.darkText,
                fontSize: 20,
                fontWeight: FontWeight.w600,
                fontFamily: FitnessAppTheme.fontName,
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.share, color: FitnessAppTheme.grey),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.more_vert, color: FitnessAppTheme.grey),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildWeekCalendar() {
    final weekDates = getWeekDates();
    final dayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FitnessAppTheme.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: FitnessAppTheme.grey.withOpacity(0.2),
            offset: const Offset(1.1, 1.1),
            blurRadius: 10.0,
          ),
        ],
      ),
      child: Column(
        children: [
          // Week range and navigation
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.chevron_left, color: FitnessAppTheme.grey),
                onPressed: () {
                  setState(() {
                    currentWeekOffset--;
                  });
                },
              ),
              Text(
                getWeekRange(),
                style: TextStyle(
                  color: FitnessAppTheme.darkText,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  fontFamily: FitnessAppTheme.fontName,
                ),
              ),
              IconButton(
                icon: Icon(Icons.chevron_right, color: FitnessAppTheme.grey),
                onPressed: () {
                  setState(() {
                    currentWeekOffset++;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Week days
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (index) {
              final date = weekDates[index];
              final isToday = date.day == DateTime.now().day &&
                  date.month == DateTime.now().month;
              final isSelected = date.day == selectedDate.day &&
                  date.month == selectedDate.month;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDate = date;
                  });
                },
                child: Column(
                  children: [
                    Text(
                      dayNames[index],
                      style: TextStyle(
                        color: FitnessAppTheme.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: isToday ? HexColor('#6B88D6') : Colors.transparent,
                        shape: BoxShape.circle,
                        border: isSelected && !isToday
                            ? Border.all(color: HexColor('#6B88D6'), width: 2)
                            : null,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${date.day}',
                        style: TextStyle(
                          color: isToday ? Colors.white : FitnessAppTheme.darkText,
                          fontSize: 16,
                          fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Mini activity ring
                    _buildMiniActivityRing(
                      isActive: index <= 1, // Only first two days have activity
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniActivityRing({required bool isActive}) {
    return SizedBox(
      width: 45,
      height: 45,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer ring (Steps - Light Green)
          CustomPaint(
            painter: MiniRingPainter(
              progress: isActive ? 0.8 : 0,
              color: HexColor('#E7F1A8'),
              backgroundColor: HexColor('#E7F1A8').withOpacity(0.2),
              strokeWidth: 4,
            ),
            size: const Size(45, 45),
          ),
          // Middle ring (Calories - Medium Blue)
          CustomPaint(
            painter: MiniRingPainter(
              progress: isActive ? 0.65 : 0,
              color: HexColor('#6B88D6'),
              backgroundColor: HexColor('#6B88D6').withOpacity(0.2),
              strokeWidth: 4,
            ),
            size: const Size(33, 33),
          ),
          // Inner ring (Duration - Dark Blue)
          CustomPaint(
            painter: MiniRingPainter(
              progress: isActive ? 0.5 : 0,
              color: HexColor('#364C84'),
              backgroundColor: HexColor('#364C84').withOpacity(0.2),
              strokeWidth: 4,
            ),
            size: const Size(21, 21),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: FitnessAppTheme.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: FitnessAppTheme.grey.withOpacity(0.2),
            offset: const Offset(1.1, 1.1),
            blurRadius: 10.0,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left side - Large activity ring
          Expanded(
            flex: 2,
            child: _buildLargeActivityRing(),
          ),
          const SizedBox(width: 24),
          // Right side - Metrics
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMetric(
                  icon: Icons.circle,
                  iconColor: HexColor('#E7F1A8'),
                  label: 'Steps',
                  value: activityData['steps'].toString(),
                  goal: '${activityData['stepsGoal']} steps',
                ),
                const SizedBox(height: 16),
                _buildMetric(
                  icon: Icons.circle,
                  iconColor: HexColor('#6B88D6'),
                  label: 'Calories',
                  value: activityData['calories'].toString(),
                  goal: '${activityData['caloriesGoal']} kcal',
                ),
                const SizedBox(height: 16),
                _buildMetric(
                  icon: Icons.circle,
                  iconColor: HexColor('#364C84'),
                  label: 'Workout Duration',
                  value: activityData['duration'].toString(),
                  goal: '${activityData['durationGoal']} min',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLargeActivityRing() {
    return AnimatedBuilder(
      animation: animationController!,
      builder: (context, child) {
        return SizedBox(
          width: 180,
          height: 180,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer ring (Steps - Light Green)
              CustomPaint(
                painter: DetailedActivityRingPainter(
                  progress: (activityData['steps'] / activityData['stepsGoal']) *
                      animationController!.value,
                  color: HexColor('#E7F1A8'),
                  backgroundColor: HexColor('#E7F1A8').withOpacity(0.2),
                  strokeWidth: 10,
                  radius: 80,
                ),
                size: const Size(180, 180),
              ),
              // Middle ring (Calories - Medium Blue)
              CustomPaint(
                painter: DetailedActivityRingPainter(
                  progress:
                      (activityData['calories'] / activityData['caloriesGoal']) *
                          animationController!.value,
                  color: HexColor('#6B88D6'),
                  backgroundColor: HexColor('#6B88D6').withOpacity(0.2),
                  strokeWidth: 10,
                  radius: 58,
                ),
                size: const Size(136, 136),
              ),
              // Inner ring (Duration - Dark Blue)
              CustomPaint(
                painter: DetailedActivityRingPainter(
                  progress:
                      (activityData['duration'] / activityData['durationGoal']) *
                          animationController!.value,
                  color: HexColor('#364C84'),
                  backgroundColor: HexColor('#364C84').withOpacity(0.2),
                  strokeWidth: 10,
                  radius: 36,
                ),
                size: const Size(92, 92),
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
        );
      },
    );
  }

  Widget _buildMetric({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required String goal,
  }) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 12),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: FitnessAppTheme.grey,
                  fontSize: 14,
                  fontFamily: FitnessAppTheme.fontName,
                ),
              ),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: value,
                      style: TextStyle(
                        color: FitnessAppTheme.darkText,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: FitnessAppTheme.fontName,
                      ),
                    ),
                    TextSpan(
                      text: ' / $goal',
                      style: TextStyle(
                        color: FitnessAppTheme.grey.withOpacity(0.6),
                        fontSize: 14,
                        fontFamily: FitnessAppTheme.fontName,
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

  Widget _buildInfoCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FitnessAppTheme.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: FitnessAppTheme.grey.withOpacity(0.2),
            offset: const Offset(1.1, 1.1),
            blurRadius: 10.0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.location_on,
                color: Color(0xFF9C27B0),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Distance: ${activityData['distance']} km',
                style: TextStyle(
                  color: FitnessAppTheme.darkText,
                  fontSize: 16,
                  fontFamily: FitnessAppTheme.fontName,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Vitality Rings provides a visual representation of your daily activities. Reaching the daily goals of Vitality Rings can help improve your physical and mental health.',
            style: TextStyle(
              color: FitnessAppTheme.grey,
              fontSize: 14,
              height: 1.5,
              fontFamily: FitnessAppTheme.fontName,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: HexColor('#6B88D6'),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Go to Exercise',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: HexColor('#6B88D6').withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.fitness_center,
                  color: HexColor('#6B88D6'),
                  size: 32,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChartsSection() {
    return Column(
      children: [
        _buildChartCard(
          title: 'Steps',
          subtitle: 'Daily Avg: 457 steps',
          chartWidget: _buildBarChart([200, 150, 300, 250, 400, 350, 600]),
        ),
        _buildChartCard(
          title: 'Calories',
          subtitle: 'Daily Avg: 52 kcal',
          chartWidget: _buildBarChart([30, 20, 40, 35, 50, 45, 28]),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildChartCard({
    required String title,
    required String subtitle,
    required Widget chartWidget,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FitnessAppTheme.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: FitnessAppTheme.grey.withOpacity(0.2),
            offset: const Offset(1.1, 1.1),
            blurRadius: 10.0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: FitnessAppTheme.darkText,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: FitnessAppTheme.fontName,
                ),
              ),
              Icon(Icons.chevron_right, color: FitnessAppTheme.grey),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: FitnessAppTheme.grey,
              fontSize: 14,
              fontFamily: FitnessAppTheme.fontName,
            ),
          ),
          const SizedBox(height: 20),
          chartWidget,
        ],
      ),
    );
  }

  Widget _buildBarChart(List<double> values) {
    final maxValue = values.reduce(math.max);

    return SizedBox(
      height: 130,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(
          values.length,
          (index) {
            final height = (values[index] / maxValue) * 100;
            final dayNames = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

            return Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 30,
                    height: height,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          HexColor('#6B88D6'),
                          HexColor('#6B88D6').withOpacity(0.5),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    dayNames[index],
                    style: TextStyle(
                      color: FitnessAppTheme.grey,
                      fontSize: 12,
                      fontFamily: FitnessAppTheme.fontName,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// Mini ring painter for calendar
class MiniRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color backgroundColor;
  final double strokeWidth;

  MiniRingPainter({
    required this.progress,
    required this.color,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - strokeWidth / 2;

    // Background
    final bgPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    // Progress
    if (progress > 0) {
      final progressPaint = Paint()
        ..color = color
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      final sweepAngle = (2 * math.pi) * progress;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(MiniRingPainter oldDelegate) => true;
}

// Detailed activity ring painter
class DetailedActivityRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color backgroundColor;
  final double strokeWidth;
  final double radius;

  DetailedActivityRingPainter({
    required this.progress,
    required this.color,
    required this.backgroundColor,
    required this.strokeWidth,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Background ring
    final bgPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    // Progress ring
    if (progress > 0) {
      final progressPaint = Paint()
        ..color = color
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      final sweepAngle = (2 * math.pi) * progress;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        sweepAngle,
        false,
        progressPaint,
      );

      // Draw dot at the end of progress
      final angle = -math.pi / 2 + sweepAngle;
      final dotX = center.dx + radius * math.cos(angle);
      final dotY = center.dy + radius * math.sin(angle);

      final dotPaint = Paint()..color = color;

      canvas.drawCircle(Offset(dotX, dotY), strokeWidth / 2 + 2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(DetailedActivityRingPainter oldDelegate) => true;
}
