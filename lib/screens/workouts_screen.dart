import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/workout_model.dart';
import '../theme/app_theme.dart';
import '../widgets/workout_card.dart';
import 'workout_detail_screen.dart';

class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  WorkoutCategory? _selected;

  List<Workout> get _list => _selected == null ? MockData.workouts : MockData.byCategory(_selected!);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('Workouts'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: SizedBox(
              height: 52,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                children: [
                  _Pill(label: 'All 🏅', selected: _selected == null, onTap: () => setState(() => _selected = null)),
                  ...MockData.allCategories.map((cat) => _Pill(
                    label: '${cat.emoji} ${cat.label}',
                    selected: _selected == cat,
                    onTap: () => setState(() => _selected = _selected == cat ? null : cat),
                  )),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ListView.builder(
                itemCount: _list.length,
                itemBuilder: (_, i) {
                  final w = _list[i];
                  return WorkoutCard(
                    workout: w,
                    horizontal: true,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WorkoutDetailScreen(workout: w))),
                    onFavoriteToggle: (_) => setState(() { w.isFavorite = !w.isFavorite; }),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Pill({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        decoration: BoxDecoration(
          color: selected ? AppTheme.primary : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: selected ? Colors.white : Colors.grey[700])),
      ),
    );
  }
}
