import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/stock_provider.dart';
import '../providers/language_provider.dart';
import '../l10n/app_localizations.dart';
import '../widgets/indicator_card.dart';
import '../widgets/recommendation_card.dart';
import '../widgets/price_chart.dart';
import '../widgets/theme_switch.dart';
import '../widgets/financial_ratios_card.dart';
import '../widgets/trading_statistics_card.dart';
import '../services/financial_calculator.dart';
import '../models/financial_ratios.dart';

class AnalysisScreen extends StatefulWidget {
  final int? stockIndex;

  const AnalysisScreen({super.key, this.stockIndex});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<StockProvider, LanguageProvider>(
      builder: (context, stockProvider, languageProvider, child) {
        final l10n = AppLocalizations(languageProvider.currentLanguage);

        if (stockProvider.stockDataList.isEmpty) {
          return Scaffold(
            appBar: AppBar(
              title: Text(l10n.analysis),
              backgroundColor: Theme.of(context).colorScheme.primary,
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.analytics_outlined,
                    size: 64,
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.noDataAvailable,
                    style: GoogleFonts.cairo(fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.addStockDataFirst,
                    style: GoogleFonts.cairo(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.background,
          appBar: AppBar(
            title: Text(
              widget.stockIndex != null ? stockProvider.stockDataList[widget.stockIndex!].symbol : l10n.analysis,
              style: GoogleFonts.cairo(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            backgroundColor: Theme.of(context).colorScheme.primary,
            elevation: 0,
            actions: [
              const ThemeSwitch(isCompact: true),
            ],
            bottom: TabBar(
              controller: _tabController,
              indicatorColor: Theme.of(context).colorScheme.onPrimary,
              labelColor: Theme.of(context).colorScheme.onPrimary,
              unselectedLabelColor: Theme.of(context).colorScheme.onPrimary.withOpacity(0.7),
              tabs: [
                Tab(
                  icon: const Icon(Icons.trending_up),
                  text: l10n.overview,
                ),
                Tab(
                  icon: const Icon(Icons.analytics),
                  text: l10n.technicalIndicators,
                ),
                Tab(
                  icon: const Icon(Icons.account_balance_wallet),
                  text: 'المؤشرات المالية',
                ),
                Tab(
                  icon: const Icon(Icons.recommend),
                  text: l10n.recommendation,
                ),
              ],
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              _buildOverviewTab(context, stockProvider, l10n),
              _buildIndicatorsTab(context, stockProvider, l10n),
              _buildFinancialTab(context, stockProvider, l10n),
              _buildRecommendationTab(context, stockProvider, l10n),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOverviewTab(BuildContext context, StockProvider stockProvider, AppLocalizations l10n) {
    final stock =
        widget.stockIndex != null ? stockProvider.stockDataList[widget.stockIndex!] : stockProvider.latestStockData!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price Chart
          Container(
            width: double.infinity,
            height: 300,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.shadow.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: PriceChart(
              stockData: stockProvider.stockDataList,
              isRTL: Provider.of<LanguageProvider>(context).isRTL,
            ),
          ),

          const SizedBox(height: 24),

          // Current Price Card
          _buildPriceCard(context, stock, l10n),

          const SizedBox(height: 16),

          // Key Metrics
          _buildKeyMetrics(context, stock, l10n),
        ],
      ),
    );
  }

  Widget _buildIndicatorsTab(BuildContext context, StockProvider stockProvider, AppLocalizations l10n) {
    final indicators = stockProvider.currentIndicators;

    if (indicators == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calculate_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.insufficientData,
              style: GoogleFonts.cairo(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.addMoreData,
              style: GoogleFonts.cairo(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Moving Averages
          _buildIndicatorSection(
            context,
            l10n.movingAverages,
            Icons.trending_up,
            [
              IndicatorCard(
                title: l10n.sma5,
                value: indicators.sma5,
                unit: '',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
              IndicatorCard(
                title: l10n.sma10,
                value: indicators.sma10,
                unit: '',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
              IndicatorCard(
                title: l10n.sma20,
                value: indicators.sma20,
                unit: '',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
              IndicatorCard(
                title: l10n.sma50,
                value: indicators.sma50,
                unit: '',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
              IndicatorCard(
                title: l10n.sma200,
                value: indicators.sma200,
                unit: '',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Oscillators
          _buildIndicatorSection(
            context,
            l10n.oscillators,
            Icons.waves,
            [
              IndicatorCard(
                title: l10n.rsi,
                value: indicators.rsi,
                unit: '%',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
              IndicatorCard(
                title: l10n.macd,
                value: indicators.macd,
                unit: '',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
              IndicatorCard(
                title: l10n.stochasticK,
                value: indicators.stochasticK,
                unit: '%',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
              IndicatorCard(
                title: l10n.williamsR,
                value: indicators.williamsR,
                unit: '%',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Support & Resistance
          _buildIndicatorSection(
            context,
            l10n.supportResistance,
            Icons.horizontal_rule,
            [
              IndicatorCard(
                title: l10n.supportLevel,
                value: indicators.supportLevel,
                unit: '',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
              IndicatorCard(
                title: l10n.resistanceLevel,
                value: indicators.resistanceLevel,
                unit: '',
                isRTL: Provider.of<LanguageProvider>(context).isRTL,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialTab(BuildContext context, StockProvider stockProvider, AppLocalizations l10n) {
    final stock =
        widget.stockIndex != null ? stockProvider.stockDataList[widget.stockIndex!] : stockProvider.latestStockData!;

    // حساب المؤشرات المالية
    final financialRatios = FinancialCalculator.calculateFinancialRatios(stock);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Financial Ratios Card
          FinancialRatiosCard(
            ratios: financialRatios,
            isRTL: Provider.of<LanguageProvider>(context).isRTL,
          ),

          const SizedBox(height: 20),

          // Trading Statistics Card (if available)
          if (stock.tradingStatistics != null) ...[
            TradingStatisticsCard(
              statistics: stock.tradingStatistics!,
              isRTL: Provider.of<LanguageProvider>(context).isRTL,
            ),
            const SizedBox(height: 20),
          ],

          // Additional Analysis
          _buildAdditionalAnalysis(context, financialRatios, l10n),
        ],
      ),
    );
  }

  Widget _buildAdditionalAnalysis(BuildContext context, FinancialRatios ratios, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.shadow.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.insights,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'تحليل إضافي',
                style: GoogleFonts.cairo(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Valuation Analysis
          _buildAnalysisItem(
            context,
            'تحليل القيمة',
            ratios.valuationStatus,
            ratios.isOvervalued
                ? Colors.red
                : ratios.isUndervalued
                    ? Colors.green
                    : Colors.blue,
          ),

          const SizedBox(height: 12),

          // Support & Resistance Analysis
          _buildAnalysisItem(
            context,
            'قوة الدعم',
            '${(ratios.supportStrength * 100).toInt()}%',
            Colors.green,
          ),

          const SizedBox(height: 12),

          _buildAnalysisItem(
            context,
            'قوة المقاومة',
            '${(ratios.resistanceStrength * 100).toInt()}%',
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisItem(BuildContext context, String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.cairo(
            fontSize: 14,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: color.withOpacity(0.3),
            ),
          ),
          child: Text(
            value,
            style: GoogleFonts.cairo(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendationTab(BuildContext context, StockProvider stockProvider, AppLocalizations l10n) {
    final recommendation = stockProvider.currentRecommendation;

    if (recommendation == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.recommend_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noRecommendation,
              style: GoogleFonts.cairo(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.addMoreData,
              style: GoogleFonts.cairo(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          RecommendationCard(
            recommendation: recommendation,
            isRTL: Provider.of<LanguageProvider>(context).isRTL,
            showDetails: true,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceCard(BuildContext context, dynamic stock, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary.withOpacity(0.1),
            Theme.of(context).colorScheme.secondary.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            stock.symbol,
            style: GoogleFonts.cairo(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            stock.name,
            style: GoogleFonts.cairo(
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.currentPrice,
                    style: GoogleFonts.cairo(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                  Text(
                    '\$${stock.currentPrice.toStringAsFixed(2)}',
                    style: GoogleFonts.cairo(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    l10n.change,
                    style: GoogleFonts.cairo(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        stock.change >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
                        color: stock.change >= 0 ? Colors.green : Colors.red,
                        size: 20,
                      ),
                      Text(
                        '${stock.change >= 0 ? '+' : ''}\$${stock.change.toStringAsFixed(2)}',
                        style: GoogleFonts.cairo(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: stock.change >= 0 ? Colors.green : Colors.red,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${stock.changePercent >= 0 ? '+' : ''}${stock.changePercent.toStringAsFixed(2)}%',
                    style: GoogleFonts.cairo(
                      fontSize: 14,
                      color: stock.change >= 0 ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKeyMetrics(BuildContext context, dynamic stock, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.shadow.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.keyMetrics,
            style: GoogleFonts.cairo(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildMetricItem(
                  context,
                  l10n.openPrice,
                  '\$${stock.openPrice.toStringAsFixed(2)}',
                  Icons.lock_open,
                ),
              ),
              Expanded(
                child: _buildMetricItem(
                  context,
                  l10n.highPrice,
                  '\$${stock.highPrice.toStringAsFixed(2)}',
                  Icons.trending_up,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildMetricItem(
                  context,
                  l10n.lowPrice,
                  '\$${stock.lowPrice.toStringAsFixed(2)}',
                  Icons.trending_down,
                ),
              ),
              Expanded(
                child: _buildMetricItem(
                  context,
                  l10n.volume,
                  _formatNumber(stock.volume),
                  Icons.bar_chart,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricItem(BuildContext context, String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
            size: 20,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.cairo(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.cairo(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicatorSection(BuildContext context, String title, IconData icon, List<Widget> indicators) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.shadow.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.cairo(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: indicators,
          ),
        ],
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else {
      return number.toString();
    }
  }
}
