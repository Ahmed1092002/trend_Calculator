class TradingStatistics {
  final DateTime lastUpdate;
  final int currentVolume;
  final int weeklyAverage;
  final double weeklyChangePercent;
  final int monthlyAverage;
  final double monthlyChangePercent;
  final int quarterlyAverage;
  final double quarterlyChangePercent;
  final int semiAnnualAverage;
  final double semiAnnualChangePercent;
  final int annualAverage;
  final double annualChangePercent;

  TradingStatistics({
    required this.lastUpdate,
    required this.currentVolume,
    required this.weeklyAverage,
    required this.weeklyChangePercent,
    required this.monthlyAverage,
    required this.monthlyChangePercent,
    required this.quarterlyAverage,
    required this.quarterlyChangePercent,
    required this.semiAnnualAverage,
    required this.semiAnnualChangePercent,
    required this.annualAverage,
    required this.annualChangePercent,
  });

  factory TradingStatistics.fromJson(Map<String, dynamic> json) {
    return TradingStatistics(
      lastUpdate: DateTime.parse(json['lastUpdate'] ?? DateTime.now().toIso8601String()),
      currentVolume: json['currentVolume'] ?? 0,
      weeklyAverage: json['weeklyAverage'] ?? 0,
      weeklyChangePercent: (json['weeklyChangePercent'] ?? 0.0).toDouble(),
      monthlyAverage: json['monthlyAverage'] ?? 0,
      monthlyChangePercent: (json['monthlyChangePercent'] ?? 0.0).toDouble(),
      quarterlyAverage: json['quarterlyAverage'] ?? 0,
      quarterlyChangePercent: (json['quarterlyChangePercent'] ?? 0.0).toDouble(),
      semiAnnualAverage: json['semiAnnualAverage'] ?? 0,
      semiAnnualChangePercent: (json['semiAnnualChangePercent'] ?? 0.0).toDouble(),
      annualAverage: json['annualAverage'] ?? 0,
      annualChangePercent: (json['annualChangePercent'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lastUpdate': lastUpdate.toIso8601String(),
      'currentVolume': currentVolume,
      'weeklyAverage': weeklyAverage,
      'weeklyChangePercent': weeklyChangePercent,
      'monthlyAverage': monthlyAverage,
      'monthlyChangePercent': monthlyChangePercent,
      'quarterlyAverage': quarterlyAverage,
      'quarterlyChangePercent': quarterlyChangePercent,
      'semiAnnualAverage': semiAnnualAverage,
      'semiAnnualChangePercent': semiAnnualChangePercent,
      'annualAverage': annualAverage,
      'annualChangePercent': annualChangePercent,
    };
  }

  // Helper methods for analysis
  bool get isHighVolume {
    return currentVolume > weeklyAverage * 1.5;
  }

  bool get isLowVolume {
    return currentVolume < weeklyAverage * 0.5;
  }

  String get volumeStatus {
    if (isHighVolume) return 'حجم تداول عالي';
    if (isLowVolume) return 'حجم تداول منخفض';
    return 'حجم تداول طبيعي';
  }

  double get volumeStrength {
    double strength = 0;
    if (weeklyChangePercent > 0) strength += 0.2;
    if (monthlyChangePercent > 0) strength += 0.2;
    if (quarterlyChangePercent > 0) strength += 0.2;
    if (semiAnnualChangePercent > 0) strength += 0.2;
    if (annualChangePercent > 0) strength += 0.2;
    return strength;
  }

  String get trendAnalysis {
    int positiveChanges = 0;
    if (weeklyChangePercent > 0) positiveChanges++;
    if (monthlyChangePercent > 0) positiveChanges++;
    if (quarterlyChangePercent > 0) positiveChanges++;
    if (semiAnnualChangePercent > 0) positiveChanges++;
    if (annualChangePercent > 0) positiveChanges++;

    if (positiveChanges >= 4) return 'اتجاه صاعد قوي';
    if (positiveChanges >= 3) return 'اتجاه صاعد';
    if (positiveChanges >= 2) return 'اتجاه مختلط';
    if (positiveChanges >= 1) return 'اتجاه هابط';
    return 'اتجاه هابط قوي';
  }

  // Format numbers for display
  String formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else {
      return number.toString();
    }
  }

  String formatPercent(double percent) {
    return '${percent >= 0 ? '+' : ''}${percent.toStringAsFixed(2)}%';
  }
}
