import 'package:flutter/material.dart';
import '../models/trainer.dart';
import '../theme/app_theme.dart';

class TrainerCard extends StatelessWidget {
  final Trainer trainer;
  const TrainerCard({super.key, required this.trainer});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 168,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                color: AppColors.surfaceRaised,
                child: Image.asset(trainer.imageAsset, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(trainer.name,
              style: AppTheme.body(14, weight: FontWeight.w700),
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text(trainer.specialty,
              style: AppTheme.body(11.5, color: AppColors.textSecondary),
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star_rounded,
                  size: 15, color: AppColors.primaryBright),
              const SizedBox(width: 3),
              Text('${trainer.rating}',
                  style: AppTheme.body(12, weight: FontWeight.w700)),
              const SizedBox(width: 6),
              Text('· ${trainer.yearsExperience} yrs',
                  style: AppTheme.body(11, color: AppColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}
