enum RecommendationType {
  strongBuy,
  buy,
  hold,
  sell,
  strongSell,
}

enum SignalStrength {
  weak,
  moderate,
  strong,
  veryStrong,
}

class AnalysisRecommendation {
  final RecommendationType recommendation;
  final SignalStrength strength;
  final String title;
  final String description;
  final List<String> reasons;
  final double confidence;
  final DateTime generatedAt;

  AnalysisRecommendation({
    required this.recommendation,
    required this.strength,
    required this.title,
    required this.description,
    required this.reasons,
    required this.confidence,
    required this.generatedAt,
  });

  String get recommendationText {
    switch (recommendation) {
      case RecommendationType.strongBuy:
        return 'شراء قوي';
      case RecommendationType.buy:
        return 'شراء';
      case RecommendationType.hold:
        return 'احتفاظ';
      case RecommendationType.sell:
        return 'بيع';
      case RecommendationType.strongSell:
        return 'بيع قوي';
    }
  }

  String get strengthText {
    switch (strength) {
      case SignalStrength.weak:
        return 'ضعيف';
      case SignalStrength.moderate:
        return 'متوسط';
      case SignalStrength.strong:
        return 'قوي';
      case SignalStrength.veryStrong:
        return 'قوي جداً';
    }
  }

  factory AnalysisRecommendation.fromJson(Map<String, dynamic> json) {
    return AnalysisRecommendation(
      recommendation: RecommendationType.values[json['recommendation'] ?? 0],
      strength: SignalStrength.values[json['strength'] ?? 0],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      reasons: List<String>.from(json['reasons'] ?? []),
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      generatedAt: DateTime.parse(
          json['generatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recommendation': recommendation.index,
      'strength': strength.index,
      'title': title,
      'description': description,
      'reasons': reasons,
      'confidence': confidence,
      'generatedAt': generatedAt.toIso8601String(),
    };
  }
}
