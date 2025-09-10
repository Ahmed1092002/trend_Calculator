import '../models/stock_data.dart';
import '../models/technical_indicators.dart';
import '../models/analysis_recommendation.dart';

class AnalysisEngine {
  static AnalysisRecommendation generateRecommendation(
    StockData stockData,
    TechnicalIndicators indicators,
  ) {
    List<String> reasons = [];
    int buySignals = 0;
    int sellSignals = 0;
    double confidence = 0.0;

    // RSI Analysis
    if (indicators.rsi < 30) {
      buySignals += 2;
      reasons.add('مؤشر القوة النسبية (RSI) في منطقة البيع المفرط');
    } else if (indicators.rsi > 70) {
      sellSignals += 2;
      reasons.add('مؤشر القوة النسبية (RSI) في منطقة الشراء المفرط');
    } else if (indicators.rsi > 50) {
      buySignals += 1;
      reasons.add('مؤشر القوة النسبية (RSI) إيجابي');
    } else {
      sellSignals += 1;
      reasons.add('مؤشر القوة النسبية (RSI) سلبي');
    }

    // Moving Averages Analysis
    if (stockData.currentPrice > indicators.sma20 &&
        indicators.sma20 > indicators.sma50) {
      buySignals += 2;
      reasons.add('السعر أعلى من المتوسطات المتحركة مع ترتيب صحيح');
    } else if (stockData.currentPrice < indicators.sma20 &&
        indicators.sma20 < indicators.sma50) {
      sellSignals += 2;
      reasons.add('السعر أقل من المتوسطات المتحركة مع ترتيب سلبي');
    }

    // MACD Analysis
    if (indicators.macd > indicators.macdSignal &&
        indicators.macdHistogram > 0) {
      buySignals += 1;
      reasons.add('مؤشر MACD إيجابي');
    } else if (indicators.macd < indicators.macdSignal &&
        indicators.macdHistogram < 0) {
      sellSignals += 1;
      reasons.add('مؤشر MACD سلبي');
    }

    // Bollinger Bands Analysis
    if (stockData.currentPrice < indicators.bollingerLower) {
      buySignals += 1;
      reasons.add('السعر قريب من الحد السفلي لشريط بولينجر');
    } else if (stockData.currentPrice > indicators.bollingerUpper) {
      sellSignals += 1;
      reasons.add('السعر قريب من الحد العلوي لشريط بولينجر');
    }

    // Stochastic Analysis
    if (indicators.stochasticK < 20 && indicators.stochasticD < 20) {
      buySignals += 1;
      reasons.add('مؤشر ستوكاستيك في منطقة البيع');
    } else if (indicators.stochasticK > 80 && indicators.stochasticD > 80) {
      sellSignals += 1;
      reasons.add('مؤشر ستوكاستيك في منطقة الشراء');
    }

    // Williams %R Analysis
    if (indicators.williamsR < -80) {
      buySignals += 1;
      reasons.add('مؤشر ويليامز %R في منطقة البيع المفرط');
    } else if (indicators.williamsR > -20) {
      sellSignals += 1;
      reasons.add('مؤشر ويليامز %R في منطقة الشراء المفرط');
    }

    // Support and Resistance Analysis
    double priceToSupport =
        ((stockData.currentPrice - indicators.supportLevel) /
                indicators.supportLevel) *
            100;
    double priceToResistance =
        ((indicators.resistanceLevel - stockData.currentPrice) /
                stockData.currentPrice) *
            100;

    if (priceToSupport < 5) {
      buySignals += 1;
      reasons.add('السعر قريب من مستوى الدعم');
    } else if (priceToResistance < 5) {
      sellSignals += 1;
      reasons.add('السعر قريب من مستوى المقاومة');
    }

    // Volume Analysis (simplified)
    if (stockData.volume > 1000000) {
      // High volume threshold
      if (buySignals > sellSignals) {
        buySignals += 1;
        reasons.add('حجم التداول عالي مع إشارات شراء');
      } else if (sellSignals > buySignals) {
        sellSignals += 1;
        reasons.add('حجم التداول عالي مع إشارات بيع');
      }
    }

    // Determine recommendation
    RecommendationType recommendation;
    SignalStrength strength;
    String title;
    String description;

    int totalSignals = buySignals + sellSignals;
    if (totalSignals == 0) {
      recommendation = RecommendationType.hold;
      strength = SignalStrength.weak;
      title = 'لا توجد إشارات واضحة';
      description = 'لا توجد إشارات تقنية واضحة للشراء أو البيع';
      confidence = 0.3;
    } else {
      double buyRatio = buySignals / totalSignals;

      if (buyRatio >= 0.8) {
        recommendation = RecommendationType.strongBuy;
        strength = SignalStrength.veryStrong;
        title = 'إشارة شراء قوية جداً';
        description = 'معظم المؤشرات الفنية تشير إلى فرصة شراء ممتازة';
        confidence = 0.9;
      } else if (buyRatio >= 0.6) {
        recommendation = RecommendationType.buy;
        strength = SignalStrength.strong;
        title = 'إشارة شراء قوية';
        description = 'المؤشرات الفنية تشير إلى فرصة شراء جيدة';
        confidence = 0.75;
      } else if (buyRatio >= 0.4) {
        recommendation = RecommendationType.hold;
        strength = SignalStrength.moderate;
        title = 'احتفاظ محايد';
        description = 'المؤشرات الفنية مختلطة، يُنصح بالاحتفاظ';
        confidence = 0.5;
      } else if (buyRatio >= 0.2) {
        recommendation = RecommendationType.sell;
        strength = SignalStrength.strong;
        title = 'إشارة بيع قوية';
        description = 'المؤشرات الفنية تشير إلى ضرورة البيع';
        confidence = 0.75;
      } else {
        recommendation = RecommendationType.strongSell;
        strength = SignalStrength.veryStrong;
        title = 'إشارة بيع قوية جداً';
        description = 'معظم المؤشرات الفنية تشير إلى ضرورة البيع الفوري';
        confidence = 0.9;
      }
    }

    return AnalysisRecommendation(
      recommendation: recommendation,
      strength: strength,
      title: title,
      description: description,
      reasons: reasons,
      confidence: confidence,
      generatedAt: DateTime.now(),
    );
  }

  static List<String> getKeyFactors() {
    return [
      'مؤشر القوة النسبية (RSI) - يحدد ما إذا كان السهم في منطقة شراء أو بيع مفرط',
      'المتوسطات المتحركة - تظهر اتجاه السعر على المدى الطويل',
      'مؤشر MACD - يحدد التغيرات في قوة واتجاه الاتجاه',
      'شريط بولينجر - يحدد مستويات الدعم والمقاومة الديناميكية',
      'مؤشر ستوكاستيك - يقيس موقع السعر بالنسبة لنطاق السعر',
      'مؤشر ويليامز %R - يحدد مستويات البيع والشراء المفرط',
      'حجم التداول - يؤكد قوة الإشارات الفنية',
      'مستويات الدعم والمقاومة - تحدد نقاط الدخول والخروج المثلى',
      'متوسط المدى الحقيقي (ATR) - يقيس تقلبات السعر',
      'التحليل الأساسي - يدرس البيانات المالية للشركة',
    ];
  }

  static Map<String, String> getIndicatorDescriptions() {
    return {
      'RSI':
          'مؤشر القوة النسبية: يقيس سرعة ومدى تغير الأسعار. قيم أعلى من 70 تشير إلى شراء مفرط، وأقل من 30 تشير إلى بيع مفرط.',
      'MACD':
          'مؤشر التقارب والتباعد للمتوسطات المتحركة: يظهر العلاقة بين متوسطين متحركين لسعر السهم.',
      'SMA': 'المتوسط المتحرك البسيط: متوسط سعر السهم خلال فترة زمنية محددة.',
      'EMA': 'المتوسط المتحرك الأسي: يعطي وزن أكبر للأسعار الحديثة.',
      'Bollinger Bands':
          'شرائط بولينجر: تتكون من متوسط متحرك وخطين علوي وسفلي يمثلان الانحراف المعياري.',
      'Stochastic':
          'مؤشر ستوكاستيك: يقارن سعر الإغلاق مع نطاق الأسعار خلال فترة معينة.',
      'Williams %R':
          'مؤشر ويليامز: يقيس موقع سعر الإغلاق في نطاق أعلى وأقل سعر.',
      'ATR':
          'متوسط المدى الحقيقي: يقيس تقلبات السعر ويساعد في تحديد مستويات وقف الخسارة.',
    };
  }
}
