class HealthMetricsData {
  final String titleTxt;
  final String metricValue;
  final String metricUnit;
  final String subtitleTxt;
  final String startColor;
  final String endColor;
  final String iconPath;

  HealthMetricsData({
    required this.titleTxt,
    required this.metricValue,
    required this.metricUnit,
    required this.subtitleTxt,
    required this.startColor,
    required this.endColor,
    required this.iconPath,
  });

  static List<HealthMetricsData> healthMetricsDataList = <HealthMetricsData>[
    HealthMetricsData(
      titleTxt: 'Heart rate',
      metricValue: '72',
      metricUnit: 'BPM',
      subtitleTxt: 'Normal range',
      startColor: '95B1EE',
      endColor: '95B1EE',
      iconPath: '❤️',
    ),
    HealthMetricsData(
      titleTxt: 'Steps',
      metricValue: '8,247',
      metricUnit: 'steps',
      subtitleTxt: '82% of daily goal',
      startColor: 'E7F1A8',
      endColor: 'E2F163',
      iconPath: '👟',
    ),
    HealthMetricsData(
      titleTxt: 'Blood pressure',
      metricValue: '120/80',
      metricUnit: 'mmHg',
      subtitleTxt: 'Optimal',
      startColor: 'F56E98',
      endColor: 'F56E98',
      iconPath: '💜',
    ),
    HealthMetricsData(
      titleTxt: 'Calories burned',
      metricValue: '420',
      metricUnit: 'kcal',
      subtitleTxt: 'Active day',
      startColor: 'E7F1A8',
      endColor: 'E2F163',
      iconPath: '🔥',
    ),
  ];
}
