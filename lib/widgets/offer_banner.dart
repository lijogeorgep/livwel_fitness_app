import 'package:flutter/material.dart';
import '../models/offer.dart';
import '../theme/app_theme.dart';

class OfferBanner extends StatelessWidget {
  final Offer offer;
  const OfferBanner({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(offer.discountLabel,
                    style: AppTheme.body(11,
                        color: Colors.white, weight: FontWeight.w800)),
              ),
              Icon(offer.icon, color: AppColors.primaryBright, size: 22),
            ],
          ),
          const Spacer(),
          Text(offer.title, style: AppTheme.display(20, letterSpacing: 0.4)),
          const SizedBox(height: 4),
          Text(
            offer.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.body(12, color: AppColors.textSecondary, height: 1.3),
          ),
          const SizedBox(height: 8),
          Text(offer.validTill,
              style: AppTheme.body(10.5,
                  color: AppColors.primaryBright, weight: FontWeight.w700)),
        ],
      ),
    );
  }
}
