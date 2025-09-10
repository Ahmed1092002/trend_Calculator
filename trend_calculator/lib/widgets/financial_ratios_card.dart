import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/financial_ratios.dart';

class FinancialRatiosCard extends StatelessWidget {
  final FinancialRatios ratios;
  final bool isRTL;

  const FinancialRatiosCard({
    super.key,
    required this.ratios,
    this.isRTL = false,
  });

  @override
  Widget build(BuildContext context) {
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
          // Header
          Row(
            children: [
              Icon(
                Icons.account_balance_wallet,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'المؤشرات المالية',
                style: GoogleFonts.cairo(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Financial Ratios
          _buildRatiosSection(context),

          const SizedBox(height: 20),

          // Support & Resistance
          _buildSupportResistanceSection(context),

          const SizedBox(height: 20),

          // Valuation Analysis
          _buildValuationSection(context),
        ],
      ),
    );
  }

  Widget _buildRatiosSection(BuildContext context) {
    return Column(
      children: [
        _buildRatioRow(
          context,
          'مضاعف القيمة الدفترية',
          ratios.priceToBookRatio.toStringAsFixed(2),
          _getRatioColor(ratios.priceToBookRatio, 1.0, 3.0),
          Icons.book,
        ),
        const SizedBox(height: 12),
        _buildRatioRow(
          context,
          'مضاعف الربحية',
          ratios.priceToEarningsRatio.toStringAsFixed(2),
          _getRatioColor(ratios.priceToEarningsRatio, 10.0, 20.0),
          Icons.trending_up,
        ),
        const SizedBox(height: 12),
        _buildRatioRow(
          context,
          'القيمة الدفترية للسهم',
          ratios.bookValuePerShare.toStringAsFixed(2),
          Theme.of(context).colorScheme.primary,
          Icons.attach_money,
        ),
        const SizedBox(height: 12),
        _buildRatioRow(
          context,
          'ربحية السهم',
          ratios.earningsPerShare.toStringAsFixed(2),
          Theme.of(context).colorScheme.primary,
          Icons.monetization_on,
        ),
        const SizedBox(height: 12),
        _buildRatioRow(
          context,
          'القيمة السوقية',
          _formatMarketCap(ratios.marketCap),
          Theme.of(context).colorScheme.primary,
          Icons.business,
        ),
      ],
    );
  }

  Widget _buildSupportResistanceSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الدعم والمقاومة',
            style: GoogleFonts.cairo(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          _buildSupportResistanceRow(
            context,
            'الدعم الأول',
            ratios.firstSupportLevel.toStringAsFixed(2),
            Colors.green,
            Icons.trending_down,
          ),
          const SizedBox(height: 8),
          _buildSupportResistanceRow(
            context,
            'الدعم الثاني',
            ratios.secondSupportLevel.toStringAsFixed(2),
            Colors.lightGreen,
            Icons.trending_down,
          ),
          const SizedBox(height: 8),
          _buildSupportResistanceRow(
            context,
            'المقاومة الأولى',
            ratios.firstResistanceLevel.toStringAsFixed(2),
            Colors.red,
            Icons.trending_up,
          ),
          const SizedBox(height: 8),
          _buildSupportResistanceRow(
            context,
            'المقاومة الثانية',
            ratios.secondResistanceLevel.toStringAsFixed(2),
            Colors.deepOrange,
            Icons.trending_up,
          ),
        ],
      ),
    );
  }

  Widget _buildValuationSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _getValuationColor().withOpacity(0.1),
            _getValuationColor().withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getValuationColor().withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _getValuationIcon(),
                color: _getValuationColor(),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'تحليل القيمة',
                style: GoogleFonts.cairo(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            ratios.valuationStatus,
            style: GoogleFonts.cairo(
              fontSize: 14,
              color: _getValuationColor(),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                'قوة الدعم: ',
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              Expanded(
                child: LinearProgressIndicator(
                  value: ratios.supportStrength,
                  backgroundColor: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${(ratios.supportStrength * 100).toInt()}%',
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                'قوة المقاومة: ',
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              Expanded(
                child: LinearProgressIndicator(
                  value: ratios.resistanceStrength,
                  backgroundColor: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${(ratios.resistanceStrength * 100).toInt()}%',
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRatioRow(
    BuildContext context,
    String label,
    String value,
    Color color,
    IconData icon,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          color: color,
          size: 20,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.cairo(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
            ),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.cairo(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildSupportResistanceRow(
    BuildContext context,
    String label,
    String value,
    Color color,
    IconData icon,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          color: color,
          size: 16,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.cairo(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
            ),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.cairo(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ],
    );
  }

  Color _getRatioColor(double value, double low, double high) {
    if (value < low) return Colors.green;
    if (value > high) return Colors.red;
    return Colors.orange;
  }

  Color _getValuationColor() {
    if (ratios.isOvervalued) return Colors.red;
    if (ratios.isUndervalued) return Colors.green;
    return Colors.blue;
  }

  IconData _getValuationIcon() {
    if (ratios.isOvervalued) return Icons.trending_up;
    if (ratios.isUndervalued) return Icons.trending_down;
    return Icons.balance;
  }

  String _formatMarketCap(double marketCap) {
    if (marketCap >= 1000000000) {
      return '${(marketCap / 1000000000).toStringAsFixed(1)}B';
    } else if (marketCap >= 1000000) {
      return '${(marketCap / 1000000).toStringAsFixed(1)}M';
    } else if (marketCap >= 1000) {
      return '${(marketCap / 1000).toStringAsFixed(1)}K';
    } else {
      return marketCap.toStringAsFixed(0);
    }
  }
}
