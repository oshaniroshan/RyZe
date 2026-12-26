import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../widgets/glass_card.dart';

class PlannerScreen extends StatelessWidget {
  const PlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: RyZeColors.darkGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Daily Activity',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: RyZeColors.darkCard,
                        border: Border.all(color: Colors.white.withOpacity(0.1)),
                      ),
                      child: const Icon(Icons.calendar_today,
                          color: Colors.white, size: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Adaptive Plan',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "Today's plan (Rewritten 3 times)",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 24),

                // Timeline
                _TimelineItem(
                  time: '8:00 AM',
                  title: 'Original Plan',
                  tag: 'Plan 1',
                  tagColor: RyZeColors.purple,
                  child: _WorkoutCard(
                    title: 'Strength Training',
                    calories: '2,200 kcal',
                    desc: 'Full body strength workout',
                    intensity: 'High intensity',
                    color: RyZeColors.purple,
                    icon: Icons.fitness_center,
                  ),
                ),
                const SizedBox(height: 20),

                _TimelineItem(
                  time: '1:30 PM',
                  title: 'AI Adjustment',
                  tag: 'Plan 2',
                  tagColor: RyZeColors.success,
                  child: _WorkoutCard(
                    title: 'Light Workout',
                    calories: '2,020 kcal',
                    desc: 'Adjusting intensity & calories',
                    intensity: 'Added protein snack',
                    color: RyZeColors.success,
                    icon: Icons.self_improvement,
                  ),
                ),
                const SizedBox(height: 20),

                _TimelineItem(
                  time: '6:00 PM',
                  title: 'Final Plan',
                  tag: 'Plan 3',
                  tagColor: RyZeColors.warning,
                  child: _WorkoutCard(
                    title: 'Strength Training',
                    calories: '2,200 kcal',
                    desc: 'Full body strength workout',
                    intensity: 'High intensity',
                    color: RyZeColors.warning,
                    icon: Icons.directions_run,
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String time;
  final String title;
  final String tag;
  final Color tagColor;
  final Widget child;

  const _TimelineItem({
    required this.time,
    required this.title,
    required this.tag,
    required this.tagColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: tagColor,
                boxShadow: [
                  BoxShadow(
                    color: tagColor.withOpacity(0.5),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: 2,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                time,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: tagColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              child,
            ],
          ),
        ),
      ],
    );
  }
}

class _WorkoutCard extends StatelessWidget {
  final String title;
  final String calories;
  final String desc;
  final String intensity;
  final Color color;
  final IconData icon;

  const _WorkoutCard({
    required this.title,
    required this.calories,
    required this.desc,
    required this.intensity,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: color, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.local_fire_department,
                        color: RyZeColors.warning, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      calories,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
                Text(
                  intensity,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [color.withOpacity(0.3), color.withOpacity(0.05)],
              ),
            ),
            child: Icon(icon, color: color, size: 32),
          ),
        ],
      ),
    );
  }
}
