import 'package:flutter/material.dart';
import '../data/fitness_data.dart';
import '../models/workout_model.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/workout_card.dart';
import 'workout_detail_screen.dart';

class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  WorkoutCategory? _selected;

  List<Workout> get _list => _selected == null ? FitnessData.workouts : FitnessData.byCategory(_selected!);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppLogo(size: 28, showText: true),
                  const SizedBox(height: 12),
                  const Text('Workouts', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Category filters
            SizedBox(
              height: 38,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _Pill(label: 'All', isSelected: _selected == null, onTap: () => setState(() => _selected = null)),
                  ...FitnessData.allCategories.map((cat) {
                    final color = AppTheme.categoryColors[cat.colorIndex % AppTheme.categoryColors.length];
                    return _Pill(
                      label: cat.label,
                      color: color,
                      isSelected: _selected == cat,
                      onTap: () => setState(() => _selected = _selected == cat ? null : cat),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Results
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                '${_list.length} workout${_list.length == 1 ? '' : 's'}',
                style: TextStyle(fontSize: 13, color: AppTheme.textSecondary, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _list.length,
                itemBuilder: (_, i) {
                  final w = _list[i];
                  return WorkoutCard(
                    workout: w,
                    horizontal: true,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WorkoutDetailScreen(workout: w))),
                    onFavoriteToggle: (_) => setState(() => w.isFavorite = !w.isFavorite),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final Color? color;
  final bool isSelected;
  final VoidCallback onTap;

  const _Pill({required this.label, this.color, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppTheme.primary;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? c : c.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : c,
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
