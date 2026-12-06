// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:ui_assessment/screens/home.dart';
import 'package:ui_assessment/screens/insights.dart';
import 'package:ui_assessment/screens/journal.dart';

class HomeBottomBar extends StatelessWidget {
  final int selectedIndex;

  const HomeBottomBar({super.key, required this.selectedIndex});

  void _open(BuildContext context, int index) {
    if (index == selectedIndex) return;
    final page = switch (index) {
      0 => const HomePage(),
      1 => const JournalPage(),
      _ => const InsightsPage(),
    };
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => page,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              _NavItem(icon: Icons.home_outlined, label: 'Home', selected: selectedIndex == 0, onTap: () => _open(context, 0)),
              _NavItem(icon: Icons.auto_stories_outlined, label: 'Journal', selected: selectedIndex == 1, onTap: () => _open(context, 1)),
              _NavItem(icon: Icons.stream_rounded, label: 'Insights', selected: selectedIndex == 2, onTap: () => _open(context, 2)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xFF137688) : const Color(0xFF9CA3AF);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
