import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../widgets/glass_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: RyZeColors.darkGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Avatar
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RyZeColors.purpleGlow,
                    boxShadow: [
                      BoxShadow(
                        color: RyZeColors.purple.withOpacity(0.5),
                        blurRadius: 30,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.person,
                      size: 50, color: Colors.white),
                ),
                const SizedBox(height: 16),
                const Text(
                  'James Anderson',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'james@ryze.app',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 32),

                // Menu Items
                _MenuItem(
                  icon: Icons.person_outline,
                  title: 'Edit Profile',
                  subtitle: 'Update your information',
                  color: RyZeColors.electricBlue,
                ),
                const SizedBox(height: 12),
                _MenuItem(
                  icon: Icons.notifications_outlined,
                  title: 'Notifications',
                  subtitle: 'Manage alerts',
                  color: RyZeColors.cyan,
                ),
                const SizedBox(height: 12),
                _MenuItem(
                  icon: Icons.lock_outline,
                  title: 'Privacy & Security',
                  subtitle: 'Password & data',
                  color: RyZeColors.purple,
                ),
                const SizedBox(height: 12),
                _MenuItem(
                  icon: Icons.language,
                  title: 'Language',
                  subtitle: 'English / සිංහල',
                  color: RyZeColors.success,
                ),
                const SizedBox(height: 12),
                _MenuItem(
                  icon: Icons.help_outline,
                  title: 'Help & Support',
                  subtitle: 'FAQs & contact',
                  color: RyZeColors.warning,
                ),
                const SizedBox(height: 12),
                _MenuItem(
                  icon: Icons.logout,
                  title: 'Sign Out',
                  subtitle: 'See you soon!',
                  color: RyZeColors.magenta,
                  isDanger: true,
                ),
                const SizedBox(height: 32),
                Text(
                  'RyZe v1.0.0',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.4),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool isDanger;

  const _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDanger ? RyZeColors.magenta : Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: Colors.white.withOpacity(0.4),
          ),
        ],
      ),
    );
  }
}
