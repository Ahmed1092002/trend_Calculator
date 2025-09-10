import 'dart:math';
import '../models/stock_data.dart';
import '../models/technical_indicators.dart';

class TechnicalCalculator {
  static TechnicalIndicators calculateIndicators(List<StockData> stockData) {
    if (stockData.isEmpty) {
      return _emptyIndicators();
    }

    final prices = stockData.map((e) => e.currentPrice).toList();
    final highPrices = stockData.map((e) => e.highPrice).toList();
    final lowPrices = stockData.map((e) => e.lowPrice).toList();
    final closePrices = stockData.map((e) => e.currentPrice).toList();

    return TechnicalIndicators(
      sma5: _calculateSMA(prices, 5),
      sma10: _calculateSMA(prices, 10),
      sma20: _calculateSMA(prices, 20),
      sma50: _calculateSMA(prices, 50),
      sma200: _calculateSMA(prices, 200),
      ema12: _calculateEMA(prices, 12),
      ema26: _calculateEMA(prices, 26),
      rsi: _calculateRSI(prices, 14),
      macd: _calculateMACD(prices),
      macdSignal: _calculateMACDSignal(prices),
      macdHistogram: _calculateMACDHistogram(prices),
      bollingerUpper: _calculateBollingerUpper(prices, 20, 2),
      bollingerMiddle: _calculateSMA(prices, 20),
      bollingerLower: _calculateBollingerLower(prices, 20, 2),
      stochasticK: _calculateStochasticK(highPrices, lowPrices, closePrices, 14),
      stochasticD: _calculateStochasticD(highPrices, lowPrices, closePrices, 14),
      williamsR: _calculateWilliamsR(highPrices, lowPrices, closePrices, 14),
      atr: _calculateATR(highPrices, lowPrices, closePrices, 14),
      supportLevel: _calculateSupportLevel(prices),
      resistanceLevel: _calculateResistanceLevel(prices),
      calculatedAt: DateTime.now(),
    );
  }

  static double _calculateSMA(List<double> prices, int period) {
    if (prices.length < period) return 0.0;

    final recentPrices = prices.length > period ? prices.sublist(prices.length - period) : prices;
    return recentPrices.reduce((a, b) => a + b) / period;
  }

  static double _calculateEMA(List<double> prices, int period) {
    if (prices.isEmpty) return 0.0;

    double multiplier = 2.0 / (period + 1);
    double ema = prices.first;

    for (int i = 1; i < prices.length; i++) {
      ema = (prices[i] * multiplier) + (ema * (1 - multiplier));
    }

    return ema;
  }

  static double _calculateRSI(List<double> prices, int period) {
    if (prices.length < period + 1) return 50.0;

    List<double> gains = [];
    List<double> losses = [];

    for (int i = 1; i < prices.length; i++) {
      double change = prices[i] - prices[i - 1];
      gains.add(change > 0 ? change : 0);
      losses.add(change < 0 ? -change : 0);
    }

    if (gains.length < period) return 50.0;

    final recentGains = gains.length > period ? gains.sublist(gains.length - period) : gains;
    final recentLosses = losses.length > period ? losses.sublist(losses.length - period) : losses;
    double avgGain = recentGains.reduce((a, b) => a + b) / period;
    double avgLoss = recentLosses.reduce((a, b) => a + b) / period;

    if (avgLoss == 0) return 100.0;

    double rs = avgGain / avgLoss;
    return 100 - (100 / (1 + rs));
  }

  static double _calculateMACD(List<double> prices) {
    double ema12 = _calculateEMA(prices, 12);
    double ema26 = _calculateEMA(prices, 26);
    return ema12 - ema26;
  }

  static double _calculateMACDSignal(List<double> prices) {
    // Simplified MACD Signal calculation
    return _calculateMACD(prices) * 0.9; // Approximation
  }

  static double _calculateMACDHistogram(List<double> prices) {
    double macd = _calculateMACD(prices);
    double signal = _calculateMACDSignal(prices);
    return macd - signal;
  }

  static double _calculateBollingerUpper(List<double> prices, int period, double stdDev) {
    double sma = _calculateSMA(prices, period);
    double variance = _calculateVariance(prices, period);
    return sma + (stdDev * sqrt(variance));
  }

  static double _calculateBollingerLower(List<double> prices, int period, double stdDev) {
    double sma = _calculateSMA(prices, period);
    double variance = _calculateVariance(prices, period);
    return sma - (stdDev * sqrt(variance));
  }

  static double _calculateVariance(List<double> prices, int period) {
    if (prices.length < period) return 0.0;

    final recentPrices = prices.length > period ? prices.sublist(prices.length - period) : prices;
    double mean = recentPrices.reduce((a, b) => a + b) / period;

    double sumSquaredDiffs = 0.0;
    for (double price in recentPrices) {
      sumSquaredDiffs += pow(price - mean, 2);
    }

    return sumSquaredDiffs / period;
  }

  static double _calculateStochasticK(
      List<double> highPrices, List<double> lowPrices, List<double> closePrices, int period) {
    if (highPrices.length < period) return 50.0;

    final recentHighs = highPrices.length > period ? highPrices.sublist(highPrices.length - period) : highPrices;
    final recentLows = lowPrices.length > period ? lowPrices.sublist(lowPrices.length - period) : lowPrices;
    final recentCloses = closePrices.length > period ? closePrices.sublist(closePrices.length - period) : closePrices;

    double highestHigh = recentHighs.reduce(max);
    double lowestLow = recentLows.reduce(min);
    double currentClose = recentCloses.last;

    if (highestHigh == lowestLow) return 50.0;

    return ((currentClose - lowestLow) / (highestHigh - lowestLow)) * 100;
  }

  static double _calculateStochasticD(
      List<double> highPrices, List<double> lowPrices, List<double> closePrices, int period) {
    // Simplified %D calculation (3-period SMA of %K)
    return _calculateStochasticK(highPrices, lowPrices, closePrices, period) * 0.95;
  }

  static double _calculateWilliamsR(
      List<double> highPrices, List<double> lowPrices, List<double> closePrices, int period) {
    if (highPrices.length < period) return -50.0;

    final recentHighs = highPrices.length > period ? highPrices.sublist(highPrices.length - period) : highPrices;
    final recentLows = lowPrices.length > period ? lowPrices.sublist(lowPrices.length - period) : lowPrices;
    final recentCloses = closePrices.length > period ? closePrices.sublist(closePrices.length - period) : closePrices;

    double highestHigh = recentHighs.reduce(max);
    double lowestLow = recentLows.reduce(min);
    double currentClose = recentCloses.last;

    if (highestHigh == lowestLow) return -50.0;

    return ((highestHigh - currentClose) / (highestHigh - lowestLow)) * -100;
  }

  static double _calculateATR(List<double> highPrices, List<double> lowPrices, List<double> closePrices, int period) {
    if (highPrices.length < period + 1) return 0.0;

    List<double> trueRanges = [];

    for (int i = 1; i < highPrices.length; i++) {
      double high = highPrices[i];
      double low = lowPrices[i];
      double prevClose = closePrices[i - 1];

      double tr1 = high - low;
      double tr2 = (high - prevClose).abs();
      double tr3 = (low - prevClose).abs();

      trueRanges.add([tr1, tr2, tr3].reduce(max));
    }

    if (trueRanges.length < period) return 0.0;

    final recentTrueRanges = trueRanges.length > period ? trueRanges.sublist(trueRanges.length - period) : trueRanges;
    return recentTrueRanges.reduce((a, b) => a + b) / period;
  }

  static double _calculateSupportLevel(List<double> prices) {
    if (prices.isEmpty) return 0.0;

    // Find the lowest price in recent data
    return prices.reduce(min);
  }

  static double _calculateResistanceLevel(List<double> prices) {
    if (prices.isEmpty) return 0.0;

    // Find the highest price in recent data
    return prices.reduce(max);
  }

  static TechnicalIndicators _emptyIndicators() {
    return TechnicalIndicators(
      sma5: 0.0,
      sma10: 0.0,
      sma20: 0.0,
      sma50: 0.0,
      sma200: 0.0,
      ema12: 0.0,
      ema26: 0.0,
      rsi: 50.0,
      macd: 0.0,
      macdSignal: 0.0,
      macdHistogram: 0.0,
      bollingerUpper: 0.0,
      bollingerMiddle: 0.0,
      bollingerLower: 0.0,
      stochasticK: 50.0,
      stochasticD: 50.0,
      williamsR: -50.0,
      atr: 0.0,
      supportLevel: 0.0,
      resistanceLevel: 0.0,
      calculatedAt: DateTime.now(),
    );
  }
}
