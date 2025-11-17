class WaterEntry {
  final String id;
  final DateTime timestamp;
  final int amountMl;
  final String type; // 'cup', 'glass', 'bottle', 'custom'

  WaterEntry({
    required this.id,
    required this.timestamp,
    required this.amountMl,
    required this.type,
  });

  factory WaterEntry.fromJson(Map<String, dynamic> json) {
    return WaterEntry(
      id: json['id'] ?? '',
      timestamp: DateTime.parse(json['timestamp']),
      amountMl: json['amountMl'] ?? 0,
      type: json['type'] ?? 'custom',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'timestamp': timestamp.toIso8601String(),
      'amountMl': amountMl,
      'type': type,
    };
  }

  int get amountOz => (amountMl / 29.5735).round();
}

class WaterIntake {
  final String id;
  final DateTime date;
  final int totalMl;
  final int goalMl;
  final List<WaterEntry> entries;

  WaterIntake({
    required this.id,
    required this.date,
    required this.totalMl,
    required this.goalMl,
    required this.entries,
  });

  factory WaterIntake.fromJson(Map<String, dynamic> json) {
    return WaterIntake(
      id: json['id'] ?? '',
      date: DateTime.parse(json['date']),
      totalMl: json['totalMl'] ?? 0,
      goalMl: json['goalMl'] ?? 2500,
      entries: (json['entries'] as List?)
              ?.map((e) => WaterEntry.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'totalMl': totalMl,
      'goalMl': goalMl,
      'entries': entries.map((e) => e.toJson()).toList(),
    };
  }

  WaterIntake copyWith({
    String? id,
    DateTime? date,
    int? totalMl,
    int? goalMl,
    List<WaterEntry>? entries,
  }) {
    return WaterIntake(
      id: id ?? this.id,
      date: date ?? this.date,
      totalMl: totalMl ?? this.totalMl,
      goalMl: goalMl ?? this.goalMl,
      entries: entries ?? this.entries,
    );
  }

  int get totalOz => (totalMl / 29.5735).round();
  int get goalOz => (goalMl / 29.5735).round();
  double get percentage => totalMl / goalMl;
  int get glassesCount => (totalMl / 250).floor(); // Assuming 250ml per glass
}
