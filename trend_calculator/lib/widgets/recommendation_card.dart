import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/analysis_recommendation.dart';

class RecommendationCard extends StatelessWidget {
  final AnalysisRecommendation recommendation;
  final bool isRTL;
  final bool showDetails;

  const RecommendationCard({
    super.key,
    required this.recommendation,
    this.isRTL = false,
    this.showDetails = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _getGradientColors(context),
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: _getCardColor(context).withOpacity(0.3),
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
                _getRecommendationIcon(),
                color: _getCardColor(context),
                size: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recommendation.title,
                      style: GoogleFonts.cairo(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _getCardColor(context),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      recommendation.description,
                      style: GoogleFonts.cairo(
                        fontSize: 14,
                        color: _getCardColor(context).withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Recommendation Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _getCardColor(context).withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _getCardColor(context).withOpacity(0.5),
                width: 1,
              ),
            ),
            child: Text(
              recommendation.recommendationText,
              style: GoogleFonts.cairo(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _getCardColor(context),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Strength and Confidence
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  context,
                  'قوة الإشارة',
                  recommendation.strengthText,
                  Icons.speed,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildInfoItem(
                  context,
                  'مستوى الثقة',
                  '${(recommendation.confidence * 100).toInt()}%',
                  Icons.psychology,
                ),
              ),
            ],
          ),

          if (showDetails && recommendation.reasons.isNotEmpty) ...[
            const SizedBox(height: 16),
            Divider(
              color: _getCardColor(context).withOpacity(0.3),
              thickness: 1,
            ),
            const SizedBox(height: 12),
            Text(
              'الأسباب:',
              style: GoogleFonts.cairo(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _getCardColor(context),
              ),
            ),
            const SizedBox(height: 8),
            ...recommendation.reasons.map((reason) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        size: 16,
                        color: _getCardColor(context).withOpacity(0.7),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          reason,
                          style: GoogleFonts.cairo(
                            fontSize: 14,
                            color: _getCardColor(context).withOpacity(0.8),
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],

          const SizedBox(height: 8),

          // Timestamp
          Text(
            'تم إنشاؤها: ${_formatDateTime(recommendation.generatedAt)}',
            style: GoogleFonts.cairo(
              fontSize: 10,
              color: _getCardColor(context).withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(
      BuildContext context, String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _getCardColor(context).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getCardColor(context).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: _getCardColor(context),
            size: 20,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.cairo(
              fontSize: 12,
              color: _getCardColor(context).withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.cairo(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: _getCardColor(context),
            ),
          ),
        ],
      ),
    );
  }

  Color _getCardColor(BuildContext context) {
    switch (recommendation.recommendation) {
      case RecommendationType.strongBuy:
        return Colors.green;
      case RecommendationType.buy:
        return Colors.lightGreen;
      case RecommendationType.hold:
        return Colors.orange;
      case RecommendationType.sell:
        return Colors.red;
      case RecommendationType.strongSell:
        return Colors.deepOrange;
    }
  }

  List<Color> _getGradientColors(BuildContext context) {
    final baseColor = _getCardColor(context);
    return [
      baseColor.withOpacity(0.1),
      baseColor.withOpacity(0.05),
    ];
  }

  IconData _getRecommendationIcon() {
    switch (recommendation.recommendation) {
      case RecommendationType.strongBuy:
        return Icons.trending_up;
      case RecommendationType.buy:
        return Icons.arrow_upward;
      case RecommendationType.hold:
        return Icons.horizontal_rule;
      case RecommendationType.sell:
        return Icons.arrow_downward;
      case RecommendationType.strongSell:
        return Icons.trending_down;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'الآن';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} دقيقة';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} ساعة';
    } else {
      return '${difference.inDays} يوم';
    }
  }
}
