import 'package:flutter/material.dart';
import '../data/fitness_data.dart';
import '../models/workout_model.dart';
import '../theme/app_theme.dart';

class WorkoutDetailScreen extends StatefulWidget {
  final Workout workout;
  const WorkoutDetailScreen({super.key, required this.workout});

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  bool _started = false;

  @override
  Widget build(BuildContext context) {
    final w = widget.workout;
    final color = AppTheme.categoryColors[w.category.colorIndex % AppTheme.categoryColors.length];
    final icon = FitnessData.categoryIcon(w.category);

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: color,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.arrow_back_rounded, color: Colors.white),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () => setState(() => w.isFavorite = !w.isFavorite),
                child: Container(
                  margin: const EdgeInsets.all(8),
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    w.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: w.isFavorite ? AppTheme.accent : Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: w.imageUrl != null
                  ? Image.network(
                      w.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: color.withOpacity(0.15),
                        child: Center(child: Icon(icon, size: 80, color: color)),
                      ),
                    )
                  : Container(
                      color: color.withOpacity(0.15),
                      child: Center(child: Icon(icon, size: 80, color: color)),
                    ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _Tag(label: w.category.label, color: color),
                      const SizedBox(width: 8),
                      _Tag(label: w.difficulty.label, color: AppTheme.secondary),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(w.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
                  const SizedBox(height: 8),
                  Text(w.description, style: TextStyle(color: AppTheme.textSecondary, height: 1.5, fontSize: 14)),
                  const SizedBox(height: 20),
                  // Stats bar
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: AppTheme.cardShadow,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _Stat(Icons.timer_outlined, '${w.durationMinutes}', 'min'),
                        Container(width: 1, height: 40, color: AppTheme.divider),
                        _Stat(Icons.local_fire_department_rounded, '${w.caloriesBurn}', 'kcal', iconColor: AppTheme.accent),
                        Container(width: 1, height: 40, color: AppTheme.divider),
                        _Stat(Icons.list_rounded, '${w.exercises.length}', 'exercises'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('Exercises', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                  const SizedBox(height: 12),
                  ...w.exercises.asMap().entries.map((entry) {
                    final i = entry.key;
                    final ex = entry.value;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: AppTheme.cardShadow,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 32, height: 32,
                            decoration: BoxDecoration(
                              color: AppTheme.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13))),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(ex.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: AppTheme.textPrimary)),
                                if (ex.notes != null) Text(ex.notes!, style: TextStyle(color: AppTheme.textSecondary, fontSize: 11)),
                              ],
                            ),
                          ),
                          Text(
                            ex.durationSeconds > 0
                                ? '${ex.sets}×${ex.durationSeconds}s'
                                : '${ex.sets}×${ex.reps} reps',
                            style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 13),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 24),
                  // Tags
                  if (w.tags.isNotEmpty) ...[
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: w.tags.map((tag) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('#$tag', style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 12)),
                      )).toList(),
                    ),
                    const SizedBox(height: 24),
                  ],
                  // Start Button
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: () => setState(() {
                        _started = !_started;
                        if (!_started) w.isCompleted = true;
                      }),
                      icon: Icon(_started ? Icons.stop_rounded : Icons.play_arrow_rounded),
                      label: Text(
                        _started ? 'End Workout' : 'Start Workout',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _started ? AppTheme.dark : AppTheme.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  final Color color;
  const _Tag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
      child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color)),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String value, label;
  final Color iconColor;
  const _Stat(this.icon, this.value, this.label, {this.iconColor = AppTheme.textSecondary});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: AppTheme.textPrimary)),
        Text(label, style: TextStyle(color: AppTheme.textSecondary, fontSize: 11)),
      ],
    );
  }
}
