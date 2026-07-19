import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      (Icons.card_membership_rounded, 'My Membership'),
      (Icons.local_offer_outlined, 'My Offers'),
      (Icons.shopping_bag_outlined, 'Supplement Enquiries'),
      (Icons.bar_chart_rounded, 'Progress & Stats'),
      (Icons.payment_rounded, 'Payment Methods'),
      (Icons.notifications_none_rounded, 'Notifications'),
      (Icons.settings_outlined, 'Settings'),
      (Icons.help_outline_rounded, 'Help & Support'),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          Row(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 1.4),
                ),
                padding: const EdgeInsets.all(4),
                child: ClipOval(
                  child: Image.asset('assets/images/logo.jpg', fit: BoxFit.cover),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Karthik Suresh', style: AppTheme.display(22)),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      gradient: AppColors.redButtonGradient,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('PREMIUM MEMBER',
                        style: AppTheme.body(10, color: Colors.white, weight: FontWeight.w800)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.stroke),
            ),
            child: Column(
              children: menuItems
                  .map((item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: InkWell(
                          onTap: () {},
                          child: Row(
                            children: [
                              Icon(item.$1, color: AppColors.primaryBright, size: 20),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(item.$2, style: AppTheme.body(14)),
                              ),
                              const Icon(Icons.chevron_right_rounded,
                                  color: AppColors.textSecondary, size: 20),
                            ],
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.logout_rounded, size: 18, color: AppColors.textPrimary),
                const SizedBox(width: 8),
                Text('Log Out', style: AppTheme.body(14, weight: FontWeight.w700)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
