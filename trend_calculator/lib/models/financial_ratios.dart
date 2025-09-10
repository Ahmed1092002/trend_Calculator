class FinancialRatios {
  final double priceToBookRatio; // مضاعف القيمة الدفترية
  final double priceToEarningsRatio; // مضاعف الربحية
  final double bookValuePerShare; // القيمة الدفترية للسهم
  final double earningsPerShare; // ربحية السهم
  final double marketCap; // القيمة السوقية
  final double firstSupportLevel; // مستوى الدعم الأول
  final double secondSupportLevel; // مستوى الدعم الثاني
  final double firstResistanceLevel; // مستوى المقاومة الأولى
  final double secondResistanceLevel; // مستوى المقاومة الثانية
  final DateTime calculatedAt;

  FinancialRatios({
    required this.priceToBookRatio,
    required this.priceToEarningsRatio,
    required this.bookValuePerShare,
    required this.earningsPerShare,
    required this.marketCap,
    required this.firstSupportLevel,
    required this.secondSupportLevel,
    required this.firstResistanceLevel,
    required this.secondResistanceLevel,
    required this.calculatedAt,
  });

  factory FinancialRatios.fromJson(Map<String, dynamic> json) {
    return FinancialRatios(
      priceToBookRatio: (json['priceToBookRatio'] ?? 0.0).toDouble(),
      priceToEarningsRatio: (json['priceToEarningsRatio'] ?? 0.0).toDouble(),
      bookValuePerShare: (json['bookValuePerShare'] ?? 0.0).toDouble(),
      earningsPerShare: (json['earningsPerShare'] ?? 0.0).toDouble(),
      marketCap: (json['marketCap'] ?? 0.0).toDouble(),
      firstSupportLevel: (json['firstSupportLevel'] ?? 0.0).toDouble(),
      secondSupportLevel: (json['secondSupportLevel'] ?? 0.0).toDouble(),
      firstResistanceLevel: (json['firstResistanceLevel'] ?? 0.0).toDouble(),
      secondResistanceLevel: (json['secondResistanceLevel'] ?? 0.0).toDouble(),
      calculatedAt: DateTime.parse(json['calculatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'priceToBookRatio': priceToBookRatio,
      'priceToEarningsRatio': priceToEarningsRatio,
      'bookValuePerShare': bookValuePerShare,
      'earningsPerShare': earningsPerShare,
      'marketCap': marketCap,
      'firstSupportLevel': firstSupportLevel,
      'secondSupportLevel': secondSupportLevel,
      'firstResistanceLevel': firstResistanceLevel,
      'secondResistanceLevel': secondResistanceLevel,
      'calculatedAt': calculatedAt.toIso8601String(),
    };
  }

  // Helper methods for analysis
  bool get isOvervalued {
    return priceToEarningsRatio > 20 || priceToBookRatio > 3;
  }

  bool get isUndervalued {
    return priceToEarningsRatio < 10 && priceToBookRatio < 1.5;
  }

  bool get isFairValue {
    return !isOvervalued && !isUndervalued;
  }

  String get valuationStatus {
    if (isOvervalued) return 'مقيم بأعلى من قيمته';
    if (isUndervalued) return 'مقيم بأقل من قيمته';
    return 'مقيم بقيمته العادلة';
  }

  double get supportStrength {
    double strength = 0;
    if (firstSupportLevel > 0) strength += 0.5;
    if (secondSupportLevel > 0) strength += 0.3;
    return strength;
  }

  double get resistanceStrength {
    double strength = 0;
    if (firstResistanceLevel > 0) strength += 0.5;
    if (secondResistanceLevel > 0) strength += 0.3;
    return strength;
  }
}
