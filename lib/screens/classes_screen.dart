import 'package:flutter/material.dart';
import '../models/class_session.dart';
import '../theme/app_theme.dart';
import '../widgets/class_card.dart';

class ClassesScreen extends StatefulWidget {
  const ClassesScreen({super.key});

  @override
  State<ClassesScreen> createState() => _ClassesScreenState();
}

class _ClassesScreenState extends State<ClassesScreen> {
  final List<String> _filters = ['All', 'HIIT', 'Strength', 'Yoga', 'Bodybuilding'];
  String _selected = 'All';

  @override
  Widget build(BuildContext context) {
    final filtered = _selected == 'All'
        ? demoClasses
        : demoClasses.where((c) => c.category == _selected).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Text('Classes', style: AppTheme.display(30)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
            child: Text('Book your next session at the arena',
                style: AppTheme.body(13, color: AppColors.textSecondary)),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                final f = _filters[i];
                final isSelected = f == _selected;
                return GestureDetector(
                  onTap: () => setState(() => _selected = f),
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
                    child: Text(f,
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
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) => ClassCard(session: filtered[i], onBook: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: AppColors.surfaceRaised,
                    content: Text('Booked "${filtered[i].title}"',
                        style: AppTheme.body(13)),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
