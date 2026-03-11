import 'package:flutter/material.dart';
import '../data/fitness_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notifications = true;
  bool _darkMode = false;
  bool _restReminders = true;

  @override
  Widget build(BuildContext context) {
    final logs = FitnessData.workoutLogs;
    final totalCal = logs.fold(0, (s, l) => s + l.caloriesBurned);
    final totalMin = logs.fold(0, (s, l) => s + l.durationMinutes);

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const AppLogo(size: 28, showText: true),
              const SizedBox(height: 16),
              const Text('Profile', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
              const SizedBox(height: 24),
              // Avatar card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=120&h=120&fit=crop&auto=format',
                        width: 62, height: 62,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 62, height: 62,
                          decoration: BoxDecoration(color: AppTheme.accent, borderRadius: BorderRadius.circular(18)),
                          child: const Center(child: Text('AA', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22))),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Alex Athlete', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20)),
                          const SizedBox(height: 4),
                          Text('Intermediate  ·  6 month streak', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Stats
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
                    _StatBox(value: '${logs.length}', label: 'Workouts'),
                    Container(width: 1, height: 40, color: AppTheme.divider),
                    _StatBox(value: '$totalCal', label: 'Cal Burned'),
                    Container(width: 1, height: 40, color: AppTheme.divider),
                    _StatBox(value: '${totalMin}m', label: 'Active'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Settings
              const Text('Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppTheme.cardShadow,
                ),
                child: Column(
                  children: [
                    _Toggle(icon: Icons.notifications_outlined, label: 'Workout Reminders', value: _notifications, onChanged: (v) => setState(() => _notifications = v)),
                    Divider(height: 1, indent: 16, endIndent: 16, color: AppTheme.divider),
                    _Toggle(icon: Icons.dark_mode_outlined, label: 'Dark Mode', value: _darkMode, onChanged: (v) => setState(() => _darkMode = v)),
                    Divider(height: 1, indent: 16, endIndent: 16, color: AppTheme.divider),
                    _Toggle(icon: Icons.self_improvement_outlined, label: 'Rest Day Reminders', value: _restReminders, onChanged: (v) => setState(() => _restReminders = v)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text('More', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppTheme.cardShadow,
                ),
                child: Column(
                  children: [
                    _MenuItem(icon: Icons.emoji_events_outlined, label: 'Achievements'),
                    Divider(height: 1, indent: 16, endIndent: 16, color: AppTheme.divider),
                    _MenuItem(icon: Icons.share_outlined, label: 'Share FitTrail'),
                    Divider(height: 1, indent: 16, endIndent: 16, color: AppTheme.divider),
                    _MenuItem(icon: Icons.feedback_outlined, label: 'Send Feedback'),
                    Divider(height: 1, indent: 16, endIndent: 16, color: AppTheme.divider),
                    _MenuItem(icon: Icons.info_outline, label: 'About'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Center(child: Text('FitTrail v1.0.0', style: TextStyle(color: AppTheme.textSecondary, fontSize: 12))),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String value, label;
  const _StatBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.primary)),
        Text(label, style: TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
      ],
    );
  }
}

class _Toggle extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _Toggle({required this.icon, required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primary),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500, color: AppTheme.textPrimary)),
      trailing: Switch(value: value, onChanged: onChanged, activeColor: AppTheme.primary),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MenuItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primary),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500, color: AppTheme.textPrimary)),
      trailing: Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary.withOpacity(0.5), size: 20),
    );
  }
}
