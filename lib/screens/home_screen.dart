import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/fitness_data.dart';
import '../models/workout_model.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';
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
    final featured = FitnessData.featured;
    final recentLogs = FitnessData.workoutLogs.take(3).toList();
    final goals = FitnessData.goals;
    final hour = DateTime.now().hour;
    final greeting = hour < 12 ? 'Good Morning' : hour < 17 ? 'Good Afternoon' : 'Good Evening';

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppTheme.surface,
        body: Column(
          children: [
            // Green status bar + header
            Container(
              color: AppTheme.primary,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const AppLogo(size: 32, showText: true, lightText: true),
                          Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.notifications_outlined, color: Colors.white, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(greeting, style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.7), fontWeight: FontWeight.w500)),
                              const SizedBox(height: 2),
                              const Text('Ready to Train', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
                            ],
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.network(
                              'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=100&h=100&fit=crop&auto=format',
                              width: 50, height: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 50, height: 50,
                                decoration: BoxDecoration(color: AppTheme.accent, borderRadius: BorderRadius.circular(14)),
                                child: const Center(child: Text('AA', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16))),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _QuickStat(icon: Icons.fitness_center_rounded, value: '${FitnessData.totalWorkoutsThisWeek}', label: 'Workouts'),
                            Container(width: 1, height: 36, color: Colors.white.withOpacity(0.2)),
                            _QuickStat(icon: Icons.local_fire_department_rounded, value: '${FitnessData.totalCaloriesThisWeek}', label: 'Calories'),
                            Container(width: 1, height: 36, color: Colors.white.withOpacity(0.2)),
                            const _QuickStat(icon: Icons.trending_up_rounded, value: '5', label: 'Day Streak'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Scrollable content
            Expanded(
              child: CustomScrollView(
                slivers: [
                  // Weekly Goals
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                      child: const Text('Weekly Goals', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 90,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: goals.length,
                        itemBuilder: (_, i) {
                          final g = goals[i];
                          final goalIcons = [Icons.event_available, Icons.local_fire_department, Icons.schedule, Icons.bolt];
                          final goalColors = [AppTheme.primary, AppTheme.error, AppTheme.secondary, AppTheme.accent];
                          return Container(
                            width: 140,
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppTheme.cardBg,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: AppTheme.cardShadow,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(goalIcons[i], size: 16, color: goalColors[i]),
                                    const SizedBox(width: 6),
                                    Expanded(child: Text(g.title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis)),
                                  ],
                                ),
                                const Spacer(),
                                Text('${g.current}/${g.target} ${g.unit}', style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                                const SizedBox(height: 4),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(3),
                                  child: LinearProgressIndicator(
                                    value: g.progress,
                                    backgroundColor: AppTheme.divider,
                                    valueColor: AlwaysStoppedAnimation(g.progress >= 1 ? AppTheme.success : goalColors[i]),
                                    minHeight: 5,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  // Featured
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Featured Workouts', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                          Text('${featured.length} total', style: TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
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
                                onFavoriteToggle: (_) => setState(() => w.isFavorite = !w.isFavorite),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  // Recent activity
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                      child: const Text('Recent Activity', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, i) {
                          final log = recentLogs[i];
                          final workout = FitnessData.workouts.firstWhere((w) => w.id == log.workoutId, orElse: () => FitnessData.workouts.first);
                          final color = AppTheme.categoryColors[workout.category.colorIndex % AppTheme.categoryColors.length];
                          final icon = FitnessData.categoryIcon(workout.category);
                          final diff = DateTime.now().difference(log.date).inDays;
                          final dateLabel = diff == 0 ? 'Today' : diff == 1 ? 'Yesterday' : '$diff days ago';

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
                                  width: 44, height: 44,
                                  decoration: BoxDecoration(
                                    color: color.withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(icon, size: 22, color: color),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(workout.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: AppTheme.textPrimary)),
                                      Text('${log.durationMinutes} min  ·  ${log.caloriesBurned} kcal', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                                    ],
                                  ),
                                ),
                                Text(dateLabel, style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                              ],
                            ),
                          );
                        },
                        childCount: recentLogs.length,
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 20)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickStat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _QuickStat({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.accent, size: 20),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11)),
      ],
    );
  }
}
