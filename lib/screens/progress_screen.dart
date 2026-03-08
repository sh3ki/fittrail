import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weekly = MockData.weeklyCalories;
    final logs = MockData.workoutLogs;
    final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(title: const Text('Progress'), backgroundColor: Colors.white, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary cards
            Row(
              children: [
                Expanded(child: _SummaryCard(label: 'Total Workouts', value: '${logs.length}', emoji: '💪', color: AppTheme.primary)),
                const SizedBox(width: 12),
                Expanded(child: _SummaryCard(label: 'Calories Burned', value: '${logs.fold(0, (s, l) => s + l.caloriesBurned)}', emoji: '🔥', color: AppTheme.secondary)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _SummaryCard(label: 'Active Time', value: '${logs.fold(0, (s, l) => s + l.durationMinutes)}m', emoji: '⏱️', color: AppTheme.accent)),
                const SizedBox(width: 12),
                Expanded(child: _SummaryCard(label: 'This Week', value: '${MockData.totalWorkoutsThisWeek}', emoji: '📅', color: AppTheme.warning)),
              ],
            ),
            const SizedBox(height: 24),

            // Weekly calories bar chart
            const Text('Weekly Calories Burned', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Container(
              height: 200,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.softShadow),
              child: BarChart(
                BarChartData(
                  maxY: weekly.reduce((a, b) => a > b ? a : b) * 1.3 + 50,
                  barGroups: List.generate(7, (i) => BarChartGroupData(
                    x: i,
                    barRods: [BarChartRodData(
                      toY: weekly[i],
                      gradient: weekly[i] > 0 ? LinearGradient(colors: [AppTheme.primary, AppTheme.primary.withOpacity(0.6)], begin: Alignment.topCenter, end: Alignment.bottomCenter) : null,
                      color: weekly[i] > 0 ? null : Colors.grey[200],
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
                      getTitlesWidget: (v, _) => Text(days[v.toInt()], style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    )),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) => FlLine(color: Colors.grey[100]!, strokeWidth: 1),
                  ),
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Goals progress
            const Text('Goals Progress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            ...MockData.goals.map((g) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: AppTheme.softShadow),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(g.emoji, style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                      Expanded(child: Text(g.title, style: const TextStyle(fontWeight: FontWeight.w700))),
                      Text('${g.current}/${g.target} ${g.unit}', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: g.progress,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(g.progress >= 1 ? AppTheme.accent : AppTheme.primary),
                      minHeight: 10,
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String label, value, emoji;
  final Color color;

  const _SummaryCard({required this.label, required this.value, required this.emoji, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color, color.withOpacity(0.7)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}
