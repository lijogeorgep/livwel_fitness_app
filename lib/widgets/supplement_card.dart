import 'package:flutter/material.dart';
import '../models/supplement.dart';
import '../theme/app_theme.dart';

class SupplementCard extends StatelessWidget {
  final Supplement supplement;
  final VoidCallback? onEnquire;

  const SupplementCard({super.key, required this.supplement, this.onEnquire});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.surfaceRaised,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(supplement.icon, color: AppColors.primaryBright, size: 22),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: supplement.inStock
                      ? AppColors.success.withValues(alpha: 0.14)
                      : AppColors.textDisabled.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  supplement.inStock ? 'IN STOCK' : 'SOLD OUT',
                  style: AppTheme.body(9,
                      color: supplement.inStock
                          ? AppColors.success
                          : AppColors.textSecondary,
                      weight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(supplement.name,
              style: AppTheme.body(13.5, weight: FontWeight.w700),
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text(supplement.brand,
              style: AppTheme.body(11, color: AppColors.textSecondary)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(supplement.price,
                  style: AppTheme.body(15,
                      color: AppColors.primaryBright, weight: FontWeight.w800)),
              GestureDetector(
                onTap: supplement.inStock ? onEnquire : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: supplement.inStock
                        ? AppColors.primary
                        : AppColors.surfaceRaised,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Enquire',
                    style: AppTheme.body(11.5,
                        color: supplement.inStock
                            ? Colors.white
                            : AppColors.textDisabled,
                        weight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
