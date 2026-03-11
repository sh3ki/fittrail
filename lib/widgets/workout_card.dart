import 'package:flutter/material.dart';
import '../data/fitness_data.dart';
import '../models/workout_model.dart';
import '../theme/app_theme.dart';

class WorkoutCard extends StatelessWidget {
  final Workout workout;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onFavoriteToggle;
  final bool horizontal;

  const WorkoutCard({
    super.key,
    required this.workout,
    this.onTap,
    this.onFavoriteToggle,
    this.horizontal = false,
  });

  @override
  Widget build(BuildContext context) {
    return horizontal ? _buildHorizontal() : _buildVertical();
  }

  Widget _buildVertical() {
    final color = AppTheme.categoryColors[workout.category.colorIndex % AppTheme.categoryColors.length];
    final icon = FitnessData.categoryIcon(workout.category);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppTheme.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Stack(
                children: [
                  workout.imageUrl != null
                      ? Image.network(
                          workout.imageUrl!,
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 100,
                            color: color.withOpacity(0.12),
                            child: Center(child: Icon(icon, size: 44, color: color)),
                          ),
                        )
                      : Container(
                          height: 100,
                          color: color.withOpacity(0.12),
                          child: Center(child: Icon(icon, size: 44, color: color)),
                        ),
                  Positioned(
                    top: 8, right: 8,
                    child: GestureDetector(
                      onTap: () => onFavoriteToggle?.call(!workout.isFavorite),
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          workout.isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: workout.isFavorite ? AppTheme.error : AppTheme.textSecondary,
                          size: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workout.title,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.timer_outlined, size: 12, color: AppTheme.textSecondary),
                      const SizedBox(width: 3),
                      Text('${workout.durationMinutes}m', style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                      const SizedBox(width: 8),
                      Icon(Icons.local_fire_department_outlined, size: 12, color: AppTheme.accent),
                      const SizedBox(width: 3),
                      Text('${workout.caloriesBurn}', style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontal() {
    final color = AppTheme.categoryColors[workout.category.colorIndex % AppTheme.categoryColors.length];
    final icon = FitnessData.categoryIcon(workout.category);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppTheme.cardShadow,
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: workout.imageUrl != null
                  ? Image.network(
                      workout.imageUrl!,
                      width: 56, height: 56,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 56, height: 56,
                        color: color.withOpacity(0.12),
                        child: Icon(icon, size: 28, color: color),
                      ),
                    )
                  : Container(
                      width: 56, height: 56,
                      color: color.withOpacity(0.12),
                      child: Icon(icon, size: 28, color: color),
                    ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(workout.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: AppTheme.textPrimary), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text(workout.category.label, style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _Chip(Icons.timer_outlined, '${workout.durationMinutes} min'),
                      const SizedBox(width: 8),
                      _Chip(Icons.local_fire_department_outlined, '${workout.caloriesBurn} kcal', iconColor: AppTheme.accent),
                      const SizedBox(width: 8),
                      _Chip(Icons.speed_rounded, workout.difficulty.label),
                    ],
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => onFavoriteToggle?.call(!workout.isFavorite),
              child: Icon(
                workout.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: workout.isFavorite ? AppTheme.error : AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _Chip(IconData icon, String label, {Color iconColor = AppTheme.textSecondary}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: iconColor),
        const SizedBox(width: 3),
        Text(label, style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
      ],
    );
  }
}
