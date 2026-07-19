import 'package:flutter/material.dart';
import '../models/offer.dart';
import '../theme/app_theme.dart';

class OfferCard extends StatelessWidget {
  final Offer offer;
  const OfferCard({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: offer.isFeatured ? AppColors.primary : AppColors.stroke,
          width: offer.isFeatured ? 1.4 : 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              gradient: AppColors.redButtonGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(offer.icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(offer.title,
                          style: AppTheme.body(15, weight: FontWeight.w700)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(offer.discountLabel,
                          style: AppTheme.body(10.5,
                              color: Colors.white, weight: FontWeight.w800)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(offer.description,
                    style: AppTheme.body(12.5, color: AppColors.textSecondary, height: 1.3)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.event_available_rounded,
                        size: 13, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text(offer.validTill,
                        style: AppTheme.body(11, color: AppColors.textSecondary)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
