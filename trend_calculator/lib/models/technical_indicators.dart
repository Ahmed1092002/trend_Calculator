class TechnicalIndicators {
  final double sma5; // Simple Moving Average 5 days
  final double sma10; // Simple Moving Average 10 days
  final double sma20; // Simple Moving Average 20 days
  final double sma50; // Simple Moving Average 50 days
  final double sma200; // Simple Moving Average 200 days

  final double ema12; // Exponential Moving Average 12 days
  final double ema26; // Exponential Moving Average 26 days

  final double rsi; // Relative Strength Index
  final double macd; // MACD Line
  final double macdSignal; // MACD Signal Line
  final double macdHistogram; // MACD Histogram

  final double bollingerUpper; // Bollinger Bands Upper
  final double bollingerMiddle; // Bollinger Bands Middle
  final double bollingerLower; // Bollinger Bands Lower

  final double stochasticK; // Stochastic %K
  final double stochasticD; // Stochastic %D

  final double williamsR; // Williams %R
  final double atr; // Average True Range

  final double supportLevel; // Support Level
  final double resistanceLevel; // Resistance Level

  final DateTime calculatedAt;

  TechnicalIndicators({
    required this.sma5,
    required this.sma10,
    required this.sma20,
    required this.sma50,
    required this.sma200,
    required this.ema12,
    required this.ema26,
    required this.rsi,
    required this.macd,
    required this.macdSignal,
    required this.macdHistogram,
    required this.bollingerUpper,
    required this.bollingerMiddle,
    required this.bollingerLower,
    required this.stochasticK,
    required this.stochasticD,
    required this.williamsR,
    required this.atr,
    required this.supportLevel,
    required this.resistanceLevel,
    required this.calculatedAt,
  });

  factory TechnicalIndicators.fromJson(Map<String, dynamic> json) {
    return TechnicalIndicators(
      sma5: (json['sma5'] ?? 0.0).toDouble(),
      sma10: (json['sma10'] ?? 0.0).toDouble(),
      sma20: (json['sma20'] ?? 0.0).toDouble(),
      sma50: (json['sma50'] ?? 0.0).toDouble(),
      sma200: (json['sma200'] ?? 0.0).toDouble(),
      ema12: (json['ema12'] ?? 0.0).toDouble(),
      ema26: (json['ema26'] ?? 0.0).toDouble(),
      rsi: (json['rsi'] ?? 0.0).toDouble(),
      macd: (json['macd'] ?? 0.0).toDouble(),
      macdSignal: (json['macdSignal'] ?? 0.0).toDouble(),
      macdHistogram: (json['macdHistogram'] ?? 0.0).toDouble(),
      bollingerUpper: (json['bollingerUpper'] ?? 0.0).toDouble(),
      bollingerMiddle: (json['bollingerMiddle'] ?? 0.0).toDouble(),
      bollingerLower: (json['bollingerLower'] ?? 0.0).toDouble(),
      stochasticK: (json['stochasticK'] ?? 0.0).toDouble(),
      stochasticD: (json['stochasticD'] ?? 0.0).toDouble(),
      williamsR: (json['williamsR'] ?? 0.0).toDouble(),
      atr: (json['atr'] ?? 0.0).toDouble(),
      supportLevel: (json['supportLevel'] ?? 0.0).toDouble(),
      resistanceLevel: (json['resistanceLevel'] ?? 0.0).toDouble(),
      calculatedAt: DateTime.parse(
          json['calculatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sma5': sma5,
      'sma10': sma10,
      'sma20': sma20,
      'sma50': sma50,
      'sma200': sma200,
      'ema12': ema12,
      'ema26': ema26,
      'rsi': rsi,
      'macd': macd,
      'macdSignal': macdSignal,
      'macdHistogram': macdHistogram,
      'bollingerUpper': bollingerUpper,
      'bollingerMiddle': bollingerMiddle,
      'bollingerLower': bollingerLower,
      'stochasticK': stochasticK,
      'stochasticD': stochasticD,
      'williamsR': williamsR,
      'atr': atr,
      'supportLevel': supportLevel,
      'resistanceLevel': resistanceLevel,
      'calculatedAt': calculatedAt.toIso8601String(),
    };
  }
}
