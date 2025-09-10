import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class IndicatorCard extends StatelessWidget {
  final String title;
  final double value;
  final String unit;
  final bool isRTL;
  final Color? color;

  const IndicatorCard({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    this.isRTL = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final displayColor = color ?? _getValueColor(context, value);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: displayColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.cairo(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${value.toStringAsFixed(2)}$unit',
                style: GoogleFonts.cairo(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: displayColor,
                ),
              ),
              Icon(
                _getValueIcon(value),
                color: displayColor,
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 4),
          _buildValueIndicator(context, value, displayColor),
        ],
      ),
    );
  }

  Widget _buildValueIndicator(BuildContext context, double value, Color color) {
    // Create a simple indicator based on value ranges
    double indicatorValue = 0.5; // Default neutral

    if (title.contains('RSI')) {
      indicatorValue = value / 100;
    } else if (title.contains('Stochastic') || title.contains('Williams')) {
      indicatorValue = (value + 100) / 200; // Convert -100 to 100 range to 0-1
    } else if (title.contains('MACD')) {
      indicatorValue = value > 0 ? 0.7 : 0.3;
    } else {
      indicatorValue = 0.5; // Neutral for other indicators
    }

    return Container(
      height: 4,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        borderRadius: BorderRadius.circular(2),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: indicatorValue.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }

  Color _getValueColor(BuildContext context, double value) {
    if (title.contains('RSI')) {
      if (value < 30) return Colors.green; // Oversold
      if (value > 70) return Colors.red; // Overbought
      return Colors.blue; // Neutral
    } else if (title.contains('Stochastic') || title.contains('Williams')) {
      if (value < 20) return Colors.green; // Oversold
      if (value > 80) return Colors.red; // Overbought
      return Colors.blue; // Neutral
    } else if (title.contains('MACD')) {
      return value > 0 ? Colors.green : Colors.red;
    } else {
      return Theme.of(context).colorScheme.primary;
    }
  }

  IconData _getValueIcon(double value) {
    if (title.contains('RSI')) {
      if (value < 30) return Icons.trending_down; // Oversold - good to buy
      if (value > 70) return Icons.trending_up; // Overbought - good to sell
      return Icons.horizontal_rule; // Neutral
    } else if (title.contains('Stochastic') || title.contains('Williams')) {
      if (value < 20) return Icons.trending_down; // Oversold
      if (value > 80) return Icons.trending_up; // Overbought
      return Icons.horizontal_rule; // Neutral
    } else if (title.contains('MACD')) {
      return value > 0 ? Icons.trending_up : Icons.trending_down;
    } else {
      return Icons.analytics;
    }
  }
}
