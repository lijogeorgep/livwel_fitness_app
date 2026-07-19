import 'package:flutter/material.dart';
import '../models/offer.dart';
import '../theme/app_theme.dart';
import '../widgets/offer_card.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final featured = demoOffers.where((o) => o.isFeatured).toList();
    final others = demoOffers.where((o) => !o.isFeatured).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          Text('Offers & Promotions', style: AppTheme.display(28)),
          const SizedBox(height: 4),
          Text('Everything running at LIVWEL right now',
              style: AppTheme.body(13, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          if (featured.isNotEmpty) ...[
            Text('FEATURED',
                style: AppTheme.body(11.5,
                        color: AppColors.primaryBright, weight: FontWeight.w800)
                    .copyWith(letterSpacing: 1.2)),
            const SizedBox(height: 12),
            ...featured.map((o) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: OfferCard(offer: o),
                )),
            const SizedBox(height: 12),
          ],
          Text('ALL OFFERS',
              style: AppTheme.body(11.5,
                      color: AppColors.textSecondary, weight: FontWeight.w800)
                  .copyWith(letterSpacing: 1.2)),
          const SizedBox(height: 12),
          ...others.map((o) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OfferCard(offer: o),
              )),
        ],
      ),
    );
  }
}
