import 'package:flutter/material.dart';
import '../models/offer.dart';
import '../models/supplement.dart';
import '../theme/app_theme.dart';
import '../widgets/offer_banner.dart';
import '../widgets/section_header.dart';
import '../widgets/supplement_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final featuredOffers = demoOffers.where((o) => o.isFeatured).toList();
    final featuredSupplements = demoSupplements.take(4).toList();

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _Header()),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
            sliver: SliverToBoxAdapter(child: _GymInfoRow()),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(title: 'Current Offers', actionLabel: 'View all'),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 168,
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                scrollDirection: Axis.horizontal,
                itemCount: featuredOffers.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, i) => OfferBanner(offer: featuredOffers[i]),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(title: 'Supplements in Store', actionLabel: 'View all'),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.78,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) => SupplementCard(supplement: featuredSupplements[i]),
                childCount: featuredSupplements.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: const BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 1.2),
                    ),
                    padding: const EdgeInsets.all(4),
                    child: ClipOval(
                      child: Image.asset('assets/images/logo.jpg', fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Good morning,',
                          style: AppTheme.body(12, color: AppColors.textSecondary)),
                      Text('Karthik', style: AppTheme.body(15, weight: FontWeight.w700)),
                    ],
                  ),
                ],
              ),
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.surfaceRaised,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.stroke),
                ),
                child: const Icon(Icons.notifications_none_rounded,
                    color: AppColors.textPrimary, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text('TRAIN HARD.', style: AppTheme.display(30, letterSpacing: 1)),
          Text('LIVE WELL.',
              style: AppTheme.display(30, color: AppColors.primaryBright, letterSpacing: 1)),
        ],
      ),
    );
  }
}

class _GymInfoRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final info = [
      ('Open Now', '6 AM – 10 PM', Icons.schedule_rounded),
      ('Location', 'Thrissur, KL', Icons.location_on_outlined),
      ('Contact', 'Call gym', Icons.call_outlined),
    ];
    return Row(
      children: info
          .map((s) => Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: s == info.last ? 0 : 10),
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.stroke),
                  ),
                  child: Column(
                    children: [
                      Icon(s.$3, color: AppColors.primaryBright, size: 19),
                      const SizedBox(height: 8),
                      Text(s.$2,
                          style: AppTheme.body(11.5, weight: FontWeight.w700),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 2),
                      Text(s.$1,
                          style: AppTheme.body(10, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
              ))
          .toList(),
    );
  }
}
