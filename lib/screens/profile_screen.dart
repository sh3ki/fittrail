import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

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
    final logs = MockData.workoutLogs;
    final totalCal = logs.fold(0, (s, l) => s + l.caloriesBurned);
    final totalMin = logs.fold(0, (s, l) => s + l.durationMinutes);

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: AppTheme.primary,
            title: const Text('Profile', style: TextStyle(color: Colors.white)),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(gradient: AppTheme.blueGradient),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 16),
                      Container(
                        width: 80, height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: const Center(child: Text('🏋️', style: TextStyle(fontSize: 40))),
                      ),
                      const SizedBox(height: 10),
                      const Text('Alex Athlete', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                      const Text('Intermediate • 6 months streak', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    ],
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
                  // Stats row
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.softShadow),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _StatBox(value: '${logs.length}', label: 'Workouts'),
                        _Div(),
                        _StatBox(value: '$totalCal', label: 'Cal Burned'),
                        _Div(),
                        _StatBox(value: '${totalMin}m', label: 'Active'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text('Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.softShadow),
                    child: Column(
                      children: [
                        _Toggle(icon: Icons.notifications_outlined, label: 'Workout Reminders', value: _notifications, onChanged: (v) => setState(() => _notifications = v)),
                        _Sep(),
                        _Toggle(icon: Icons.dark_mode_outlined, label: 'Dark Mode', value: _darkMode, onChanged: (v) => setState(() => _darkMode = v)),
                        _Sep(),
                        _Toggle(icon: Icons.self_improvement_outlined, label: 'Rest Day Reminders', value: _restReminders, onChanged: (v) => setState(() => _restReminders = v)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text('More', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.softShadow),
                    child: Column(
                      children: [
                        _MenuItem(icon: Icons.emoji_events_outlined, label: 'Achievements', onTap: () {}),
                        _Sep(),
                        _MenuItem(icon: Icons.share_outlined, label: 'Share FitTrail', onTap: () {}),
                        _Sep(),
                        _MenuItem(icon: Icons.feedback_outlined, label: 'Send Feedback', onTap: () {}),
                        _Sep(),
                        _MenuItem(icon: Icons.info_outline, label: 'About FitTrail', onTap: () {}),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Center(child: Text('FitTrail v1.0.0  |  Train. Track. Transform.', style: TextStyle(color: Colors.grey[400], fontSize: 12))),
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

class _StatBox extends StatelessWidget {
  final String value, label;
  const _StatBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.primary)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}

class _Div extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(width: 1, height: 40, color: Colors.grey[200]);
}

class _Sep extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey[100]);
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
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: Switch(value: value, onChanged: onChanged, activeColor: AppTheme.primary),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppTheme.primary),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
    );
  }
}
