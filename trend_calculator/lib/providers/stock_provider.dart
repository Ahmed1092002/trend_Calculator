import 'package:flutter/foundation.dart';
import '../models/stock_data.dart';
import '../models/technical_indicators.dart';
import '../models/analysis_recommendation.dart';
import '../services/technical_calculator.dart';
import '../services/analysis_engine.dart';

class StockProvider with ChangeNotifier {
  List<StockData> _stockDataList = [];
  TechnicalIndicators? _currentIndicators;
  AnalysisRecommendation? _currentRecommendation;
  bool _isLoading = false;
  String _errorMessage = '';

  // Getters
  List<StockData> get stockDataList => _stockDataList;
  TechnicalIndicators? get currentIndicators => _currentIndicators;
  AnalysisRecommendation? get currentRecommendation => _currentRecommendation;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Add new stock data
  void addStockData(StockData stockData) {
    _stockDataList.add(stockData);
    _calculateIndicators();
    _generateRecommendation();
    notifyListeners();
  }

  // Update existing stock data
  void updateStockData(int index, StockData stockData) {
    if (index >= 0 && index < _stockDataList.length) {
      _stockDataList[index] = stockData;
      _calculateIndicators();
      _generateRecommendation();
      notifyListeners();
    }
  }

  // Remove stock data
  void removeStockData(int index) {
    if (index >= 0 && index < _stockDataList.length) {
      _stockDataList.removeAt(index);
      _calculateIndicators();
      _generateRecommendation();
      notifyListeners();
    }
  }

  // Clear all data
  void clearAllData() {
    _stockDataList.clear();
    _currentIndicators = null;
    _currentRecommendation = null;
    _errorMessage = '';
    notifyListeners();
  }

  // Calculate technical indicators
  void _calculateIndicators() {
    try {
      _isLoading = true;
      _errorMessage = '';

      if (_stockDataList.isNotEmpty) {
        _currentIndicators = TechnicalCalculator.calculateIndicators(_stockDataList);
      } else {
        _currentIndicators = null;
      }
    } catch (e) {
      _errorMessage = 'خطأ في حساب المؤشرات الفنية: $e';
      _currentIndicators = null;
    } finally {
      _isLoading = false;
    }
  }

  // Generate analysis recommendation
  void _generateRecommendation() {
    try {
      if (_stockDataList.isNotEmpty && _currentIndicators != null) {
        StockData latestStock = _stockDataList.last;
        _currentRecommendation = AnalysisEngine.generateRecommendation(
          latestStock,
          _currentIndicators!,
        );
      } else {
        _currentRecommendation = null;
      }
    } catch (e) {
      _errorMessage = 'خطأ في توليد التوصية: $e';
      _currentRecommendation = null;
    }
  }

  // Force refresh calculations
  void refreshCalculations() {
    _calculateIndicators();
    _generateRecommendation();
    notifyListeners();
  }

  // Get stock data by symbol
  StockData? getStockBySymbol(String symbol) {
    try {
      return _stockDataList.firstWhere((stock) => stock.symbol == symbol);
    } catch (e) {
      return null;
    }
  }

  // Get latest stock data
  StockData? get latestStockData {
    return _stockDataList.isNotEmpty ? _stockDataList.last : null;
  }

  // Check if we have enough data for calculations
  bool get hasEnoughData {
    return _stockDataList.length >= 5; // Minimum 5 data points for basic calculations
  }

  // Get data count
  int get dataCount => _stockDataList.length;

  // Validate stock data
  bool validateStockData(StockData stockData) {
    return stockData.currentPrice > 0 &&
        stockData.highPrice >= stockData.lowPrice &&
        stockData.highPrice >= stockData.currentPrice &&
        stockData.lowPrice <= stockData.currentPrice;
  }
}
