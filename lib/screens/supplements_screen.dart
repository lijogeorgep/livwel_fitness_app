import 'package:flutter/material.dart';
import '../models/supplement.dart';
import '../theme/app_theme.dart';
import '../widgets/supplement_card.dart';

class SupplementsScreen extends StatefulWidget {
  const SupplementsScreen({super.key});

  @override
  State<SupplementsScreen> createState() => _SupplementsScreenState();
}

class _SupplementsScreenState extends State<SupplementsScreen> {
  String _selected = 'All';

  @override
  Widget build(BuildContext context) {
    final filtered = _selected == 'All'
        ? demoSupplements
        : demoSupplements.where((s) => s.category == _selected).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Text('Supplements', style: AppTheme.display(28)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
            child: Text('Available now at the LIVWEL store counter',
                style: AppTheme.body(13, color: AppColors.textSecondary)),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: supplementCategories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                final cat = supplementCategories[i];
                final isSelected = cat == _selected;
                return GestureDetector(
                  onTap: () => setState(() => _selected = cat),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? AppColors.primary : AppColors.stroke,
                      ),
                    ),
                    child: Text(cat,
                        style: AppTheme.body(13,
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                            weight: FontWeight.w600)),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.78,
              ),
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final s = filtered[i];
                return SupplementCard(
                  supplement: s,
                  onEnquire: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: AppColors.surfaceRaised,
                        content: Text(
                          'Ask our staff at the counter about "${s.name}"',
                          style: AppTheme.body(13),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
