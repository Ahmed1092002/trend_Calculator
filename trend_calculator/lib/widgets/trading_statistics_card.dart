import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/trading_statistics.dart';

class TradingStatisticsCard extends StatelessWidget {
  final TradingStatistics statistics;
  final bool isRTL;

  const TradingStatisticsCard({
    super.key,
    required this.statistics,
    this.isRTL = false,
  });

  @override
  Widget build(BuildContext context) {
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
          // Header
          Row(
            children: [
              Icon(
                Icons.bar_chart,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'إحصائيات التداول',
                style: GoogleFonts.cairo(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const Spacer(),
              Text(
                'آخر تحديث: ${_formatDate(statistics.lastUpdate)}',
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Current Volume
          _buildVolumeSection(context),

          const SizedBox(height: 16),

          // Volume Averages
          _buildAveragesSection(context),

          const SizedBox(height: 16),

          // Analysis
          _buildAnalysisSection(context),
        ],
      ),
    );
  }

  Widget _buildVolumeSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الحجم الحالي',
                style: GoogleFonts.cairo(
                  fontSize: 14,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
              Text(
                statistics.formatNumber(statistics.currentVolume),
                style: GoogleFonts.cairo(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'حالة الحجم',
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getVolumeStatusColor().withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _getVolumeStatusColor().withOpacity(0.5),
                  ),
                ),
                child: Text(
                  statistics.volumeStatus,
                  style: GoogleFonts.cairo(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: _getVolumeStatusColor(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAveragesSection(BuildContext context) {
    return Column(
      children: [
        _buildAverageRow(
          context,
          'المتوسط الأسبوعي',
          statistics.formatNumber(statistics.weeklyAverage),
          statistics.weeklyChangePercent,
        ),
        const SizedBox(height: 8),
        _buildAverageRow(
          context,
          'المتوسط الشهري',
          statistics.formatNumber(statistics.monthlyAverage),
          statistics.monthlyChangePercent,
        ),
        const SizedBox(height: 8),
        _buildAverageRow(
          context,
          'المتوسط الربع سنوي',
          statistics.formatNumber(statistics.quarterlyAverage),
          statistics.quarterlyChangePercent,
        ),
        const SizedBox(height: 8),
        _buildAverageRow(
          context,
          'المتوسط النصف سنوي',
          statistics.formatNumber(statistics.semiAnnualAverage),
          statistics.semiAnnualChangePercent,
        ),
        const SizedBox(height: 8),
        _buildAverageRow(
          context,
          'المتوسط السنوي',
          statistics.formatNumber(statistics.annualAverage),
          statistics.annualChangePercent,
        ),
      ],
    );
  }

  Widget _buildAverageRow(
    BuildContext context,
    String label,
    String value,
    double changePercent,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.cairo(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
            ),
          ),
        ),
        Row(
          children: [
            Text(
              value,
              style: GoogleFonts.cairo(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: changePercent >= 0 ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                statistics.formatPercent(changePercent),
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: changePercent >= 0 ? Colors.green : Colors.red,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAnalysisSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'تحليل الاتجاه',
            style: GoogleFonts.cairo(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            statistics.trendAnalysis,
            style: GoogleFonts.cairo(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                'قوة الحجم: ',
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              Expanded(
                child: LinearProgressIndicator(
                  value: statistics.volumeStrength,
                  backgroundColor: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${(statistics.volumeStrength * 100).toInt()}%',
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getVolumeStatusColor() {
    if (statistics.isHighVolume) return Colors.green;
    if (statistics.isLowVolume) return Colors.red;
    return Colors.blue;
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
