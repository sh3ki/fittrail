import 'package:flutter/material.dart';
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

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: color,
            leading: BackButton(color: Colors.white),
            actions: [
              IconButton(
                icon: Icon(w.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.white),
                onPressed: () => setState(() => w.isFavorite = !w.isFavorite),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [color, color.withOpacity(0.7)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                ),
                child: Center(child: Text(w.emoji, style: const TextStyle(fontSize: 80))),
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
                  Text(w.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text(w.description, style: TextStyle(color: Colors.grey[600], height: 1.5)),
                  const SizedBox(height: 20),

                  // Stats
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.softShadow),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _Stat('${w.durationMinutes}', 'min', Icons.timer_outlined),
                        _VDivider(),
                        _Stat('${w.caloriesBurn}', 'kcal', Icons.local_fire_department_outlined, iconColor: Colors.orange),
                        _VDivider(),
                        _Stat('${w.exercises.length}', 'exercises', Icons.list_outlined),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text('Exercises', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  ...w.exercises.asMap().entries.map((entry) {
                    final i = entry.key;
                    final ex = entry.value;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: AppTheme.softShadow),
                      child: Row(
                        children: [
                          Container(
                            width: 32, height: 32,
                            decoration: BoxDecoration(gradient: AppTheme.heroGradient, borderRadius: BorderRadius.circular(8)),
                            child: Center(child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13))),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(ex.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                if (ex.notes != null) Text(ex.notes!, style: TextStyle(color: Colors.grey[500], fontSize: 11)),
                              ],
                            ),
                          ),
                          Text(
                            ex.durationSeconds > 0
                                ? '${ex.sets}×${ex.durationSeconds}s'
                                : '${ex.sets}×${ex.reps} reps',
                            style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w700, fontSize: 13),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: () => setState(() {
                        _started = !_started;
                        if (!_started) w.isCompleted = true;
                      }),
                      icon: Icon(_started ? Icons.stop_rounded : Icons.play_arrow_rounded),
                      label: Text(_started ? 'End Workout' : 'Start Workout', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _started ? Colors.grey[700] : AppTheme.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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
      decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color)),
    );
  }
}

class _Stat extends StatelessWidget {
  final String value, label;
  final IconData icon;
  final Color iconColor;

  const _Stat(this.value, this.label, this.icon, {this.iconColor = const Color(0xFF6B7280)});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: iconColor, size: 22),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
      ],
    );
  }
}

class _VDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(width: 1, height: 44, color: Colors.grey[200]);
}
