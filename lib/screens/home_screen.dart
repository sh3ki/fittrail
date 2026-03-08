import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/workout_card.dart';
import 'workout_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final featured = MockData.featured;
    final recent = MockData.workoutLogs.take(3).toList();
    final goals = MockData.goals;
    final hour = DateTime.now().hour;
    final greeting = hour < 12 ? 'Good Morning' : hour < 17 ? 'Good Afternoon' : 'Good Evening';

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: AppTheme.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(gradient: AppTheme.heroGradient),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('$greeting, Athlete! 💪', style: const TextStyle(color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 6),
                        const Text("Let's crush\nyour goals today!", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, height: 1.2)),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            _StatBadge(label: '${MockData.totalWorkoutsThisWeek} workouts', icon: Icons.fitness_center),
                            const SizedBox(width: 12),
                            _StatBadge(label: '${MockData.totalCaloriesThisWeek} kcal', icon: Icons.local_fire_department),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Goals
                  const Text('Weekly Goals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: goals.length,
                      itemBuilder: (_, i) {
                        final g = goals[i];
                        return Container(
                          width: 140,
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: AppTheme.softShadow,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [Text(g.emoji, style: const TextStyle(fontSize: 18)), const SizedBox(width: 6), Expanded(child: Text(g.title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600), maxLines: 1))]),
                              const Spacer(),
                              Text('${g.current}/${g.target} ${g.unit}', style: TextStyle(fontSize: 11, color: Colors.grey[600])),
                              const SizedBox(height: 4),
                              LinearProgressIndicator(
                                value: g.progress,
                                backgroundColor: Colors.grey[200],
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  g.progress >= 1 ? AppTheme.accent : AppTheme.primary,
                                ),
                                minHeight: 6,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Featured workouts
                  const Text('Featured Workouts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: featured.length,
                      itemBuilder: (_, i) {
                        final w = featured[i];
                        return SizedBox(
                          width: 160,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: WorkoutCard(
                              workout: w,
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WorkoutDetailScreen(workout: w))),
                              onFavoriteToggle: (_) => setState(() { w.isFavorite = !w.isFavorite; }),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Recent activity
                  const Text('Recent Activity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  ...recent.map((log) {
                    final workout = MockData.workouts.firstWhere((w) => w.id == log.workoutId, orElse: () => MockData.workouts.first);
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: AppTheme.softShadow),
                      child: Row(
                        children: [
                          Text(workout.emoji, style: const TextStyle(fontSize: 28)),
                          const SizedBox(width: 14),
                          Expanded(child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(workout.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                              Text('${log.durationMinutes} min • ${log.caloriesBurned} kcal', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                            ],
                          )),
                          Text(_formatDate(log.date), style: TextStyle(color: Colors.grey[500], fontSize: 11)),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime d) {
    final diff = DateTime.now().difference(d).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '$diff days ago';
  }
}

class _StatBadge extends StatelessWidget {
  final String label;
  final IconData icon;
  const _StatBadge({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)),
        ],
      ),
    );
  }
}
