import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/stock_data.dart';

class PriceChart extends StatelessWidget {
  final List<StockData> stockData;
  final bool isRTL;

  const PriceChart({
    super.key,
    required this.stockData,
    this.isRTL = false,
  });

  @override
  Widget build(BuildContext context) {
    if (stockData.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.show_chart,
              size: 48,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'لا توجد بيانات للرسم البياني',
              style: GoogleFonts.cairo(
                fontSize: 16,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Chart Title
        Text(
          'تطور السعر',
          style: GoogleFonts.cairo(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 16),

        // Chart
        Expanded(
          child: LineChart(
            LineChartData(
              gridData: FlGridData(
                show: true,
                drawVerticalLine: true,
                horizontalInterval: 1,
                verticalInterval: 1,
                getDrawingHorizontalLine: (value) {
                  return FlLine(
                    color:
                        Theme.of(context).colorScheme.outline.withOpacity(0.2),
                    strokeWidth: 1,
                  );
                },
                getDrawingVerticalLine: (value) {
                  return FlLine(
                    color:
                        Theme.of(context).colorScheme.outline.withOpacity(0.2),
                    strokeWidth: 1,
                  );
                },
              ),
              titlesData: FlTitlesData(
                show: true,
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 30,
                    interval: 1,
                    getTitlesWidget: (value, meta) {
                      if (value.toInt() >= 0 &&
                          value.toInt() < stockData.length) {
                        return Text(
                          '${value.toInt() + 1}',
                          style: GoogleFonts.cairo(
                            fontSize: 10,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withOpacity(0.7),
                          ),
                        );
                      }
                      return const Text('');
                    },
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: _calculateInterval(),
                    reservedSize: 40,
                    getTitlesWidget: (value, meta) {
                      return Text(
                        '\$${value.toStringAsFixed(0)}',
                        style: GoogleFonts.cairo(
                          fontSize: 10,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withOpacity(0.7),
                        ),
                      );
                    },
                  ),
                ),
              ),
              borderData: FlBorderData(
                show: true,
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                ),
              ),
              minX: 0,
              maxX: (stockData.length - 1).toDouble(),
              minY: _getMinPrice() * 0.98,
              maxY: _getMaxPrice() * 1.02,
              lineBarsData: [
                LineChartBarData(
                  spots: _getChartSpots(),
                  isCurved: true,
                  color: Theme.of(context).colorScheme.primary,
                  barWidth: 3,
                  isStrokeCapRound: true,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) {
                      return FlDotCirclePainter(
                        radius: 4,
                        color: Theme.of(context).colorScheme.primary,
                        strokeWidth: 2,
                        strokeColor: Theme.of(context).colorScheme.surface,
                      );
                    },
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color:
                        Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Chart Legend
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildLegendItem(
              context,
              'أعلى سعر',
              _getMaxPrice(),
              Colors.red,
            ),
            _buildLegendItem(
              context,
              'أقل سعر',
              _getMinPrice(),
              Colors.green,
            ),
            _buildLegendItem(
              context,
              'آخر سعر',
              stockData.last.currentPrice,
              Theme.of(context).colorScheme.primary,
            ),
          ],
        ),
      ],
    );
  }

  List<FlSpot> _getChartSpots() {
    return stockData.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value.currentPrice);
    }).toList();
  }

  double _getMinPrice() {
    return stockData.map((e) => e.currentPrice).reduce((a, b) => a < b ? a : b);
  }

  double _getMaxPrice() {
    return stockData.map((e) => e.currentPrice).reduce((a, b) => a > b ? a : b);
  }

  double _calculateInterval() {
    final minPrice = _getMinPrice();
    final maxPrice = _getMaxPrice();
    final range = maxPrice - minPrice;

    if (range < 10) return 1;
    if (range < 50) return 5;
    if (range < 100) return 10;
    if (range < 500) return 50;
    return 100;
  }

  Widget _buildLegendItem(
      BuildContext context, String label, double value, Color color) {
    return Column(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.cairo(
            fontSize: 10,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        Text(
          '\$${value.toStringAsFixed(2)}',
          style: GoogleFonts.cairo(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
