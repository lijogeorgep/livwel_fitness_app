import 'package:flutter/material.dart';
import '../models/membership_plan.dart';
import '../theme/app_theme.dart';
import '../widgets/membership_card.dart';

class MembershipScreen extends StatelessWidget {
  const MembershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          Text('Membership', style: AppTheme.display(30)),
          const SizedBox(height: 4),
          Text('Pick the plan that matches your grind',
              style: AppTheme.body(13, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          ...demoPlans.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: MembershipCard(
                plan: p,
                onSelect: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: AppColors.surfaceRaised,
                      content: Text('Selected the ${p.name} plan',
                          style: AppTheme.body(13)),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
