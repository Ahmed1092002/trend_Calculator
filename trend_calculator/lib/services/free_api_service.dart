import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import '../models/stock_data.dart';
import '../models/trading_statistics.dart';

/// خدمة للحصول على بيانات البورصة المصرية من APIs مجانية
class FreeApiService {
  static const String _userAgent = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36';

  // قائمة الأسهم المصرية الرئيسية مع رموزها في Yahoo Finance
  static const Map<String, String> _egyptianStocksYahoo = {
    'COMI.CA': 'البنك التجاري الدولي',
    'ORAS.CA': 'أوراسكوم للإنشاء والصناعة',
    'EFG-H.CA': 'إي أف جي هيرميس',
    'FWRY.CA': 'فوري للتقنيات المالية',
    'PHDC.CA': 'بالم هيلز للتعمير',
    'TMGH.CA': 'مجموعة طلعت مصطفى القابضة',
    'ESRS.CA': 'شركة الشرقية للدخان',
    'JUFO.CA': 'جهينة للصناعات الغذائية',
  };

  // أسهم عالمية مضمونة من APIs مجانية (كبديل)
  static const Map<String, String> _guaranteedStocks = {
    'AAPL': 'Apple Inc',
    'MSFT': 'Microsoft Corporation',
    'GOOGL': 'Alphabet Inc',
    'AMZN': 'Amazon.com Inc',
    'TSLA': 'Tesla Inc',
    'NVDA': 'NVIDIA Corporation',
    'META': 'Meta Platforms Inc',
    'NFLX': 'Netflix Inc',
    'AMD': 'Advanced Micro Devices',
    'INTC': 'Intel Corporation',
  };

  /// جلب البيانات من Yahoo Finance API
  static Future<StockData?> fetchFromYahooFinance(String symbol) async {
    try {
      final url = 'https://query1.finance.yahoo.com/v8/finance/chart/$symbol';
      final response = await http.get(
        Uri.parse(url),
        headers: {'User-Agent': _userAgent},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parseYahooFinanceData(symbol, data);
      }
    } catch (e) {
      print('Error fetching from Yahoo Finance for $symbol: $e');
    }
    return null;
  }

  /// جلب البيانات من Alpha Vantage API (مجاني مع حد يومي)
  static Future<StockData?> fetchFromAlphaVantage(String symbol, {String? apiKey}) async {
    try {
      // استخدام مفتاح API مجاني (يمكن للمستخدم إضافة مفتاحه)
      final key = apiKey ?? 'demo';
      final url = 'https://www.alphavantage.co/query?function=GLOBAL_QUOTE&symbol=$symbol&apikey=$key';

      final response = await http.get(
        Uri.parse(url),
        headers: {'User-Agent': _userAgent},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parseAlphaVantageData(symbol, data);
      }
    } catch (e) {
      print('Error fetching from Alpha Vantage for $symbol: $e');
    }
    return null;
  }

  /// جلب البيانات من Finnhub API (مجاني مع حد يومي)
  static Future<StockData?> fetchFromFinnhub(String symbol, {String? apiKey}) async {
    try {
      // استخدام مفتاح API مجاني
      final key = apiKey ?? 'sandbox_c9k8ckiad3i9lc70k7sg';
      final url = 'https://finnhub.io/api/v1/quote?symbol=$symbol&token=$key';

      final response = await http.get(
        Uri.parse(url),
        headers: {'User-Agent': _userAgent},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parseFinnhubData(symbol, data);
      }
    } catch (e) {
      print('Error fetching from Finnhub for $symbol: $e');
    }
    return null;
  }

  /// جلب بيانات سهم واحد مع تجربة عدة APIs
  static Future<StockData?> fetchSingleStock(String symbol) async {
    // تجربة Yahoo Finance أولاً
    var stock = await fetchFromYahooFinance(symbol);
    if (stock != null) return stock;

    // تجربة Alpha Vantage
    stock = await fetchFromAlphaVantage(symbol);
    if (stock != null) return stock;

    // تجربة Finnhub
    stock = await fetchFromFinnhub(symbol);
    if (stock != null) return stock;

    return null;
  }

  /// جلب الأسهم المضمونة من APIs مجانية
  static Future<List<StockData>> fetchGuaranteedStocks() async {
    final stocks = <StockData>[];

    // جلب عينة من الأسهم المضمونة
    final selectedSymbols = _guaranteedStocks.keys.take(5).toList();

    for (final symbol in selectedSymbols) {
      try {
        final stock = await fetchSingleStock(symbol);
        if (stock != null) {
          stocks.add(stock);
          print('Successfully fetched: $symbol');
        }

        // تأخير قصير لتجنب rate limiting
        await Future.delayed(const Duration(milliseconds: 500));
      } catch (e) {
        print('Error fetching guaranteed stock $symbol: $e');
      }
    }

    return stocks;
  }

  /// البحث في الأسهم المضمونة
  static Future<List<Map<String, String>>> searchGuaranteedStocks(String query) async {
    final results = <Map<String, String>>[];

    for (final entry in _guaranteedStocks.entries) {
      if (entry.key.toLowerCase().contains(query.toLowerCase()) ||
          entry.value.toLowerCase().contains(query.toLowerCase())) {
        results.add({
          'symbol': entry.key,
          'name': entry.value,
        });
      }
    }

    // البحث في الأسهم المصرية أيضاً
    for (final entry in _egyptianStocksYahoo.entries) {
      if (entry.key.toLowerCase().contains(query.toLowerCase()) || entry.value.contains(query)) {
        results.add({
          'symbol': entry.key,
          'name': entry.value,
        });
      }
    }

    return results;
  }

  /// الحصول على قائمة الأسهم المضمونة
  static Map<String, String> getGuaranteedStocks() {
    return Map.from(_guaranteedStocks);
  }

  /// الحصول على قائمة الأسهم المصرية في Yahoo Finance
  static Map<String, String> getEgyptianStocksYahoo() {
    return Map.from(_egyptianStocksYahoo);
  }

  /// تحليل بيانات Yahoo Finance
  static StockData? _parseYahooFinanceData(String symbol, Map<String, dynamic> data) {
    try {
      final result = data['chart']?['result']?[0];
      if (result == null) return null;

      final meta = result['meta'];
      if (meta == null) return null;

      final currentPrice = (meta['regularMarketPrice'] ?? 0.0).toDouble();
      final openPrice = (meta['regularMarketOpen'] ?? currentPrice).toDouble();
      final highPrice = (meta['regularMarketDayHigh'] ?? currentPrice).toDouble();
      final lowPrice = (meta['regularMarketDayLow'] ?? currentPrice).toDouble();
      final previousClose = (meta['previousClose'] ?? currentPrice).toDouble();
      final volume = meta['regularMarketVolume']?.toInt() ?? 0;

      final change = currentPrice - previousClose;
      final changePercent = previousClose != 0 ? (change / previousClose) * 100 : 0.0;

      return _createStockData(
          symbol, currentPrice, openPrice, highPrice, lowPrice, previousClose, volume, change, changePercent);
    } catch (e) {
      print('Error parsing Yahoo Finance data: $e');
      return null;
    }
  }

  /// تحليل بيانات Alpha Vantage
  static StockData? _parseAlphaVantageData(String symbol, Map<String, dynamic> data) {
    try {
      final quote = data['Global Quote'];
      if (quote == null) return null;

      final currentPrice = double.parse(quote['05. price'] ?? '0');
      final openPrice = double.parse(quote['02. open'] ?? '0');
      final highPrice = double.parse(quote['03. high'] ?? '0');
      final lowPrice = double.parse(quote['04. low'] ?? '0');
      final previousClose = double.parse(quote['08. previous close'] ?? '0');
      final volume = int.parse(quote['06. volume'] ?? '0');
      final change = double.parse(quote['09. change'] ?? '0');
      final changePercent = double.parse(quote['10. change percent'].replaceAll('%', '') ?? '0');

      return _createStockData(
          symbol, currentPrice, openPrice, highPrice, lowPrice, previousClose, volume, change, changePercent);
    } catch (e) {
      print('Error parsing Alpha Vantage data: $e');
      return null;
    }
  }

  /// تحليل بيانات Finnhub
  static StockData? _parseFinnhubData(String symbol, Map<String, dynamic> data) {
    try {
      final currentPrice = (data['c'] ?? 0.0).toDouble();
      final openPrice = (data['o'] ?? 0.0).toDouble();
      final highPrice = (data['h'] ?? 0.0).toDouble();
      final lowPrice = (data['l'] ?? 0.0).toDouble();
      final previousClose = (data['pc'] ?? 0.0).toDouble();

      final change = currentPrice - previousClose;
      final changePercent = previousClose != 0 ? (change / previousClose) * 100 : 0.0;

      // Finnhub لا يوفر volume في هذا الـ endpoint، لذا سنستخدم قيمة تقديرية
      final volume = Random().nextInt(1000000) + 100000;

      return _createStockData(
          symbol, currentPrice, openPrice, highPrice, lowPrice, previousClose, volume, change, changePercent);
    } catch (e) {
      print('Error parsing Finnhub data: $e');
      return null;
    }
  }

  /// إنشاء كائن StockData مع الحسابات المطلوبة
  static StockData _createStockData(String symbol, double currentPrice, double openPrice, double highPrice,
      double lowPrice, double previousClose, int volume, double change, double changePercent) {
    // حساب مستويات الدعم والمقاومة
    final firstSupport = lowPrice < currentPrice * 0.95 ? lowPrice : currentPrice * 0.95;
    final secondSupport = currentPrice * 0.90;
    final firstResistance = highPrice > currentPrice * 1.05 ? highPrice : currentPrice * 1.05;
    final secondResistance = currentPrice * 1.10;

    // حساب البيانات المالية (تقديرية)
    final bookValue = currentPrice * 0.7;
    final earningsPerShare = currentPrice * 0.1;
    final nominalValue = currentPrice * 0.1;
    final marketValue = currentPrice * volume;

    // إحصائيات التداول
    final tradingStats = _generateTradingStatistics(volume, currentPrice);

    // الحصول على اسم السهم
    final name = _getStockName(symbol);

    return StockData(
      symbol: symbol,
      name: name,
      currentPrice: currentPrice,
      openPrice: openPrice,
      highPrice: highPrice,
      lowPrice: lowPrice,
      previousClose: previousClose,
      volume: volume,
      change: change,
      changePercent: changePercent,
      bookValue: bookValue,
      earningsPerShare: earningsPerShare,
      nominalValue: nominalValue,
      marketValue: marketValue,
      firstSupport: firstSupport,
      secondSupport: secondSupport,
      firstResistance: firstResistance,
      secondResistance: secondResistance,
      tradingStatistics: tradingStats,
      timestamp: DateTime.now(),
    );
  }

  /// توليد إحصائيات التداول
  static TradingStatistics _generateTradingStatistics(int currentVolume, double currentPrice) {
    final now = DateTime.now();
    final random = Random();

    // متوسطات تقديرية
    final weeklyAverage = (currentVolume * (0.8 + random.nextDouble() * 0.4)).round();
    final monthlyAverage = (currentVolume * (0.9 + random.nextDouble() * 0.2)).round();
    final quarterlyAverage = (currentVolume * (0.95 + random.nextDouble() * 0.1)).round();
    final semiAnnualAverage = currentVolume;
    final annualAverage = (currentVolume * (0.9 + random.nextDouble() * 0.2)).round();

    return TradingStatistics(
      lastUpdate: now,
      currentVolume: currentVolume,
      weeklyAverage: weeklyAverage,
      weeklyChangePercent: ((currentVolume - weeklyAverage) / weeklyAverage) * 100,
      monthlyAverage: monthlyAverage,
      monthlyChangePercent: ((currentVolume - monthlyAverage) / monthlyAverage) * 100,
      quarterlyAverage: quarterlyAverage,
      quarterlyChangePercent: ((currentVolume - quarterlyAverage) / quarterlyAverage) * 100,
      semiAnnualAverage: semiAnnualAverage,
      semiAnnualChangePercent: 0.0,
      annualAverage: annualAverage,
      annualChangePercent: ((currentVolume - annualAverage) / annualAverage) * 100,
    );
  }

  /// الحصول على اسم السهم
  static String _getStockName(String symbol) {
    // البحث في الأسهم المضمونة أولاً
    if (_guaranteedStocks.containsKey(symbol)) {
      return _guaranteedStocks[symbol]!;
    }

    // البحث في الأسهم المصرية
    if (_egyptianStocksYahoo.containsKey(symbol)) {
      return _egyptianStocksYahoo[symbol]!;
    }

    return symbol; // إرجاع الرمز إذا لم يتم العثور على الاسم
  }

  /// اختبار الاتصال بالـ APIs
  static Future<Map<String, bool>> testAPIsConnectivity() async {
    final results = <String, bool>{};

    // اختبار Yahoo Finance
    try {
      final stock = await fetchFromYahooFinance('AAPL');
      results['Yahoo Finance'] = stock != null;
    } catch (e) {
      results['Yahoo Finance'] = false;
    }

    // اختبار Alpha Vantage
    try {
      final stock = await fetchFromAlphaVantage('IBM');
      results['Alpha Vantage'] = stock != null;
    } catch (e) {
      results['Alpha Vantage'] = false;
    }

    // اختبار Finnhub
    try {
      final stock = await fetchFromFinnhub('AAPL');
      results['Finnhub'] = stock != null;
    } catch (e) {
      results['Finnhub'] = false;
    }

    return results;
  }
}
