import 'package:flutter/material.dart';
import '../models/class_session.dart';
import '../theme/app_theme.dart';

class ClassCard extends StatelessWidget {
  final ClassSession session;
  final VoidCallback? onBook;

  const ClassCard({super.key, required this.session, this.onBook});

  @override
  Widget build(BuildContext context) {
    final almostFull = session.spotsLeft <= 5;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: AppColors.redButtonGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(session.icon, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(session.title,
                    style: AppTheme.body(15, weight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('with ${session.trainerName}',
                    style: AppTheme.body(12.5, color: AppColors.textSecondary)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.schedule_rounded,
                        size: 13, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text('${session.day} · ${session.time}',
                        style: AppTheme.body(11.5,
                            color: AppColors.textSecondary)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                almostFull ? '${session.spotsLeft} left' : 'Open',
                style: AppTheme.body(11,
                    color: almostFull
                        ? AppColors.primaryBright
                        : AppColors.success,
                    weight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: onBook,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('Book',
                      style: AppTheme.body(12,
                          color: Colors.white, weight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
