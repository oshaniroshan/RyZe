import 'package:flutter/material.dart';
import '../core/colors.dart';

class RyZeBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const RyZeBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: RyZeColors.darkCard.withOpacity(0.9),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: RyZeColors.electricBlue.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(icon: Icons.home_rounded, label: 'Home', index: 0),
          _NavItem(icon: Icons.auto_awesome_rounded, label: 'AI Coach', index: 1),
          _NavItem(icon: Icons.trending_up_rounded, label: 'Journey', index: 2),
          _NavItem(icon: Icons.calendar_today_rounded, label: 'Planner', index: 3),
          _NavItem(icon: Icons.person_rounded, label: 'Profile', index: 4),
        ].map((item) {
          final isSelected = currentIndex == item.index;
          return GestureDetector(
            onTap: () => onTap(item.index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? RyZeColors.electricBlue.withOpacity(0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    item.icon,
                    color: isSelected ? RyZeColors.cyan : Colors.white.withOpacity(0.5),
                    size: 22,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.label,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white.withOpacity(0.5),
                      fontSize: 10,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final int index;
  _NavItem({required this.icon, required this.label, required this.index});
}
