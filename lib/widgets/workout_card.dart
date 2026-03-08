import 'package:flutter/material.dart';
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
    return horizontal
        ? _HorizontalCard(workout: workout, onTap: onTap, onFavoriteToggle: onFavoriteToggle)
        : _VerticalCard(workout: workout, onTap: onTap, onFavoriteToggle: onFavoriteToggle);
  }
}

class _VerticalCard extends StatelessWidget {
  final Workout workout;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onFavoriteToggle;

  const _VerticalCard({required this.workout, this.onTap, this.onFavoriteToggle});

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.categoryColors[workout.category.colorIndex % AppTheme.categoryColors.length];
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppTheme.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [color, color.withOpacity(0.6)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Stack(
                children: [
                  Center(child: Text(workout.emoji, style: const TextStyle(fontSize: 44))),
                  Positioned(top: 8, right: 8,
                    child: GestureDetector(
                      onTap: () => onFavoriteToggle?.call(!workout.isFavorite),
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: Icon(workout.isFavorite ? Icons.favorite : Icons.favorite_border, color: workout.isFavorite ? Colors.red : Colors.grey, size: 14),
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
                  Text(workout.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _Chip(icon: Icons.timer_outlined, label: '${workout.durationMinutes}m'),
                      const SizedBox(width: 6),
                      _Chip(icon: Icons.local_fire_department_outlined, label: '${workout.caloriesBurn}', iconColor: Colors.orange),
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
}

class _HorizontalCard extends StatelessWidget {
  final Workout workout;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onFavoriteToggle;

  const _HorizontalCard({required this.workout, this.onTap, this.onFavoriteToggle});

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.categoryColors[workout.category.colorIndex % AppTheme.categoryColors.length];
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppTheme.softShadow,
        ),
        child: Row(
          children: [
            Container(
              width: 60, height: 60,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [color, color.withOpacity(0.6)]),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(child: Text(workout.emoji, style: const TextStyle(fontSize: 28))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(workout.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text(workout.category.label, style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _Chip(icon: Icons.timer_outlined, label: '${workout.durationMinutes} min'),
                      const SizedBox(width: 8),
                      _Chip(icon: Icons.local_fire_department_outlined, label: '${workout.caloriesBurn} kcal', iconColor: Colors.orange),
                      const SizedBox(width: 8),
                      _Chip(icon: Icons.fitness_center_outlined, label: workout.difficulty.label),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(workout.isFavorite ? Icons.favorite : Icons.favorite_border, color: workout.isFavorite ? Colors.red : Colors.grey),
              onPressed: () => onFavoriteToggle?.call(!workout.isFavorite),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;

  const _Chip({required this.icon, required this.label, this.iconColor = const Color(0xFF6B7280)});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: iconColor),
        const SizedBox(width: 3),
        Text(label, style: TextStyle(fontSize: 11, color: Colors.grey[700])),
      ],
    );
  }
}
