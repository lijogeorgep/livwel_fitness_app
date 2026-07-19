import 'package:flutter/material.dart';
import '../models/membership_plan.dart';
import '../theme/app_theme.dart';
import 'primary_button.dart';

class MembershipCard extends StatelessWidget {
  final MembershipPlan plan;
  final VoidCallback? onSelect;

  const MembershipCard({super.key, required this.plan, this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: plan.isPopular ? AppColors.surfaceRaised : AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: plan.isPopular ? AppColors.primary : AppColors.stroke,
          width: plan.isPopular ? 1.6 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(plan.name, style: AppTheme.display(26)),
              if (plan.isPopular)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    gradient: AppColors.redButtonGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('MOST POPULAR',
                      style: AppTheme.body(10,
                          color: Colors.white, weight: FontWeight.w800)),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(plan.price, style: AppTheme.display(32, color: AppColors.primaryBright)),
              const SizedBox(width: 6),
              Text(plan.billingCycle,
                  style: AppTheme.body(13, color: AppColors.textSecondary)),
            ],
          ),
          const SizedBox(height: 16),
          ...plan.features.map(
            (f) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_rounded,
                      size: 18, color: AppColors.primaryBright),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(f, style: AppTheme.body(13.5, height: 1.25)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          PrimaryButton(label: 'Choose ${plan.name}', onPressed: onSelect),
        ],
      ),
    );
  }
}
