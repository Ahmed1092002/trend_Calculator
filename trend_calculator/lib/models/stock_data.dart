import 'trading_statistics.dart';

class StockData {
  final String symbol;
  final String name;
  final double currentPrice;
  final double openPrice;
  final double highPrice;
  final double lowPrice;
  final double previousClose;
  final int volume;
  final double change;
  final double changePercent;
  final double bookValue; // القيمة الدفترية
  final double earningsPerShare; // ربحية السهم
  final double nominalValue; // القيمة الاسمية
  final double marketValue; // القيمة السوقية
  final double firstSupport; // الدعم الأول
  final double secondSupport; // الدعم الثاني
  final double firstResistance; // المقاومة الأولى
  final double secondResistance; // المقاومة الثانية
  final TradingStatistics? tradingStatistics; // إحصائيات التداول
  final DateTime timestamp;

  StockData({
    required this.symbol,
    required this.name,
    required this.currentPrice,
    required this.openPrice,
    required this.highPrice,
    required this.lowPrice,
    required this.previousClose,
    required this.volume,
    required this.change,
    required this.changePercent,
    required this.bookValue,
    required this.earningsPerShare,
    required this.nominalValue,
    required this.marketValue,
    required this.firstSupport,
    required this.secondSupport,
    required this.firstResistance,
    required this.secondResistance,
    this.tradingStatistics,
    required this.timestamp,
  });

  factory StockData.fromJson(Map<String, dynamic> json) {
    return StockData(
      symbol: json['symbol'] ?? '',
      name: json['name'] ?? '',
      currentPrice: (json['currentPrice'] ?? 0.0).toDouble(),
      openPrice: (json['openPrice'] ?? 0.0).toDouble(),
      highPrice: (json['highPrice'] ?? 0.0).toDouble(),
      lowPrice: (json['lowPrice'] ?? 0.0).toDouble(),
      previousClose: (json['previousClose'] ?? 0.0).toDouble(),
      volume: json['volume'] ?? 0,
      change: (json['change'] ?? 0.0).toDouble(),
      changePercent: (json['changePercent'] ?? 0.0).toDouble(),
      bookValue: (json['bookValue'] ?? 0.0).toDouble(),
      earningsPerShare: (json['earningsPerShare'] ?? 0.0).toDouble(),
      nominalValue: (json['nominalValue'] ?? 0.0).toDouble(),
      marketValue: (json['marketValue'] ?? 0.0).toDouble(),
      firstSupport: (json['firstSupport'] ?? 0.0).toDouble(),
      secondSupport: (json['secondSupport'] ?? 0.0).toDouble(),
      firstResistance: (json['firstResistance'] ?? 0.0).toDouble(),
      secondResistance: (json['secondResistance'] ?? 0.0).toDouble(),
      tradingStatistics:
          json['tradingStatistics'] != null ? TradingStatistics.fromJson(json['tradingStatistics']) : null,
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'name': name,
      'currentPrice': currentPrice,
      'openPrice': openPrice,
      'highPrice': highPrice,
      'lowPrice': lowPrice,
      'previousClose': previousClose,
      'volume': volume,
      'change': change,
      'changePercent': changePercent,
      'bookValue': bookValue,
      'earningsPerShare': earningsPerShare,
      'nominalValue': nominalValue,
      'marketValue': marketValue,
      'firstSupport': firstSupport,
      'secondSupport': secondSupport,
      'firstResistance': firstResistance,
      'secondResistance': secondResistance,
      'tradingStatistics': tradingStatistics?.toJson(),
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
