import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../data/fitness_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weekly = FitnessData.weeklyCalories;
    final logs = FitnessData.workoutLogs;
    final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final maxY = weekly.fold<double>(0, (a, b) => a > b ? a : b) * 1.3 + 50;

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppLogo(size: 28, showText: true),
              const SizedBox(height: 16),
              const Text('Progress', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
              const SizedBox(height: 20),
              // Summary cards
              Row(
                children: [
                  Expanded(child: _SummaryCard(icon: Icons.fitness_center_rounded, label: 'Total Workouts', value: '${logs.length}', color: AppTheme.primary)),
                  const SizedBox(width: 10),
                  Expanded(child: _SummaryCard(icon: Icons.local_fire_department_rounded, label: 'Calories Burned', value: '${logs.fold(0, (s, l) => s + l.caloriesBurned)}', color: AppTheme.error)),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: _SummaryCard(icon: Icons.schedule_rounded, label: 'Active Time', value: '${logs.fold(0, (s, l) => s + l.durationMinutes)}m', color: AppTheme.secondary)),
                  const SizedBox(width: 10),
                  Expanded(child: _SummaryCard(icon: Icons.event_available_rounded, label: 'This Week', value: '${FitnessData.totalWorkoutsThisWeek}', color: AppTheme.accent)),
                ],
              ),
              const SizedBox(height: 24),
              // Chart
              const Text('Weekly Calories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
              const SizedBox(height: 12),
              Container(
                height: 200,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppTheme.cardShadow,
                ),
                child: BarChart(
                  BarChartData(
                    maxY: maxY,
                    barGroups: List.generate(7, (i) => BarChartGroupData(
                      x: i,
                      barRods: [BarChartRodData(
                        toY: weekly[i],
                        color: weekly[i] > 0 ? AppTheme.primary : AppTheme.divider,
                        width: 22,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                      )],
                    )),
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (v, _) => Text(days[v.toInt()], style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                      )),
                    ),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (_) => FlLine(color: AppTheme.divider, strokeWidth: 1),
                    ),
                    borderData: FlBorderData(show: false),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Goals
              const Text('Goals Progress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
              const SizedBox(height: 12),
              ...FitnessData.goals.asMap().entries.map((entry) {
                final i = entry.key;
                final g = entry.value;
                final goalIcons = [Icons.event_available, Icons.local_fire_department, Icons.schedule, Icons.bolt];
                final goalColors = [AppTheme.primary, AppTheme.error, AppTheme.secondary, AppTheme.accent];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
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
                          Icon(goalIcons[i], size: 20, color: goalColors[i]),
                          const SizedBox(width: 8),
                          Expanded(child: Text(g.title, style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.textPrimary))),
                          Text('${g.current}/${g.target} ${g.unit}', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: g.progress,
                          backgroundColor: AppTheme.divider,
                          valueColor: AlwaysStoppedAnimation(g.progress >= 1 ? AppTheme.success : goalColors[i]),
                          minHeight: 8,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final Color color;

  const _SummaryCard({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: color)),
          Text(label, style: TextStyle(fontSize: 12, color: color.withOpacity(0.7))),
        ],
      ),
    );
  }
}
