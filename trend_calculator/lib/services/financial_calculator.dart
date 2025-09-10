import 'dart:math';
import '../models/stock_data.dart';
import '../models/financial_ratios.dart';

class FinancialCalculator {
  static FinancialRatios calculateFinancialRatios(StockData stockData) {
    // حساب مضاعف القيمة الدفترية
    double priceToBookRatio = 0.0;
    if (stockData.bookValue > 0) {
      priceToBookRatio = stockData.currentPrice / stockData.bookValue;
    }

    // حساب مضاعف الربحية
    double priceToEarningsRatio = 0.0;
    if (stockData.earningsPerShare > 0) {
      priceToEarningsRatio = stockData.currentPrice / stockData.earningsPerShare;
    }

    // حساب القيمة السوقية
    double marketCap = stockData.currentPrice * stockData.marketValue;

    // حساب مستويات الدعم والمقاومة
    double firstSupport = _calculateFirstSupport(stockData);
    double secondSupport = _calculateSecondSupport(stockData);
    double firstResistance = _calculateFirstResistance(stockData);
    double secondResistance = _calculateSecondResistance(stockData);

    return FinancialRatios(
      priceToBookRatio: priceToBookRatio,
      priceToEarningsRatio: priceToEarningsRatio,
      bookValuePerShare: stockData.bookValue,
      earningsPerShare: stockData.earningsPerShare,
      marketCap: marketCap,
      firstSupportLevel: firstSupport,
      secondSupportLevel: secondSupport,
      firstResistanceLevel: firstResistance,
      secondResistanceLevel: secondResistance,
      calculatedAt: DateTime.now(),
    );
  }

  static double _calculateFirstSupport(StockData stockData) {
    // الدعم الأول: أقل سعر في آخر 20 يوم أو القيمة الدفترية
    double historicalLow = stockData.lowPrice;
    double bookValueSupport = stockData.bookValue;

    // أخذ أقل قيمة بين السعر التاريخي والقيمة الدفترية
    return min(historicalLow, bookValueSupport);
  }

  static double _calculateSecondSupport(StockData stockData) {
    // الدعم الثاني: 80% من الدعم الأول أو القيمة الاسمية
    double firstSupport = _calculateFirstSupport(stockData);
    double nominalSupport = stockData.nominalValue;

    return min(firstSupport * 0.8, nominalSupport);
  }

  static double _calculateFirstResistance(StockData stockData) {
    // المقاومة الأولى: أعلى سعر في آخر 20 يوم أو 1.2 × السعر الحالي
    double historicalHigh = stockData.highPrice;
    double technicalResistance = stockData.currentPrice * 1.2;

    return max(historicalHigh, technicalResistance);
  }

  static double _calculateSecondResistance(StockData stockData) {
    // المقاومة الثانية: 1.5 × المقاومة الأولى
    double firstResistance = _calculateFirstResistance(stockData);
    return firstResistance * 1.5;
  }

  // حساب مؤشرات إضافية
  static Map<String, double> calculateAdditionalRatios(StockData stockData) {
    Map<String, double> ratios = {};

    // نسبة السعر إلى القيمة الاسمية
    if (stockData.nominalValue > 0) {
      ratios['priceToNominal'] = stockData.currentPrice / stockData.nominalValue;
    }

    // نسبة القيمة السوقية إلى القيمة الدفترية
    if (stockData.bookValue > 0) {
      ratios['marketToBook'] = stockData.marketValue / stockData.bookValue;
    }

    // نسبة ربحية السهم إلى السعر
    if (stockData.currentPrice > 0) {
      ratios['earningsYield'] = stockData.earningsPerShare / stockData.currentPrice;
    }

    // نسبة القيمة الدفترية إلى السعر
    if (stockData.currentPrice > 0) {
      ratios['bookYield'] = stockData.bookValue / stockData.currentPrice;
    }

    // مؤشر القوة النسبية للقيمة
    double valueStrength = 0;
    if (ratios['priceToEarnings'] != null && ratios['priceToEarnings']! < 15) valueStrength += 0.3;
    if (ratios['priceToBook'] != null && ratios['priceToBook']! < 2) valueStrength += 0.3;
    if (ratios['earningsYield'] != null && ratios['earningsYield']! > 0.05) valueStrength += 0.4;
    ratios['valueStrength'] = valueStrength;

    return ratios;
  }

  // تحليل القيمة
  static String analyzeValue(FinancialRatios ratios) {
    if (ratios.isOvervalued) {
      return 'السهم مقيم بأعلى من قيمته العادلة';
    } else if (ratios.isUndervalued) {
      return 'السهم مقيم بأقل من قيمته العادلة - فرصة استثمارية';
    } else {
      return 'السهم مقيم بقيمته العادلة';
    }
  }

  // تحليل الدعم والمقاومة
  static Map<String, String> analyzeSupportResistance(FinancialRatios ratios) {
    Map<String, String> analysis = {};

    // تحليل الدعم
    if (ratios.firstSupportLevel > 0) {
      analysis['firstSupport'] = 'الدعم الأول قوي عند ${ratios.firstSupportLevel.toStringAsFixed(2)}';
    }
    if (ratios.secondSupportLevel > 0) {
      analysis['secondSupport'] = 'الدعم الثاني عند ${ratios.secondSupportLevel.toStringAsFixed(2)}';
    }

    // تحليل المقاومة
    if (ratios.firstResistanceLevel > 0) {
      analysis['firstResistance'] = 'المقاومة الأولى عند ${ratios.firstResistanceLevel.toStringAsFixed(2)}';
    }
    if (ratios.secondResistanceLevel > 0) {
      analysis['secondResistance'] = 'المقاومة الثانية عند ${ratios.secondResistanceLevel.toStringAsFixed(2)}';
    }

    return analysis;
  }

  // حساب نقاط الدخول والخروج
  static Map<String, double> calculateEntryExitPoints(StockData stockData, FinancialRatios ratios) {
    Map<String, double> points = {};

    // نقطة الدخول المثلى (عند الدعم الأول)
    points['entryPoint'] = ratios.firstSupportLevel;

    // نقطة الخروج الأولى (عند المقاومة الأولى)
    points['exitPoint1'] = ratios.firstResistanceLevel;

    // نقطة الخروج الثانية (عند المقاومة الثانية)
    points['exitPoint2'] = ratios.secondResistanceLevel;

    // نقطة وقف الخسارة (تحت الدعم الثاني)
    points['stopLoss'] = ratios.secondSupportLevel * 0.95;

    // نقطة جني الأرباح (عند 1.5 × نقطة الدخول)
    points['takeProfit'] = points['entryPoint']! * 1.5;

    return points;
  }
}
