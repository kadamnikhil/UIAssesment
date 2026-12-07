// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:ui_assessment/screens/home.dart';
import 'package:ui_assessment/screens/insights.dart';
import 'package:ui_assessment/screens/journal.dart';
import 'package:ui_assessment/constants/colors.dart';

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
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 18,
            offset: Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
          child: Row(
            children: [
              _NavItem(
                icon: 'assets/images/home_color.png',
                idleIcon: 'assets/images/home_plan.png',
                label: 'Home',
                selected: selectedIndex == 0,
                onTap: () => _open(context, 0),
              ),
              _NavItem(
                icon: 'assets/images/journal_color.png',
                idleIcon: 'assets/images/journal_plan.png',
                label: 'Journal',
                selected: selectedIndex == 1,
                onTap: () => _open(context, 1),
              ),
              _NavItem(
                icon: 'assets/images/insights_color.png',
                idleIcon: 'assets/images/insights_plan.png',
                label: 'Insights',
                selected: selectedIndex == 2,
                onTap: () => _open(context, 2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String icon;
  final String idleIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.idleIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.tealNav : AppColors.navIdle;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 10,
                  child: selected
                      ? const Center(
                          child: SizedBox(
                            width: 40,
                            height: 10,
                            child: CustomPaint(
                              painter: _ActiveMarkPainter(),
                            ),
                          ),
                        )
                      : null,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 26,
                  child: Center(
                    child: Image.asset(
                      selected ? icon : idleIcon,
                      height: 22,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 11,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActiveMarkPainter extends CustomPainter {
  const _ActiveMarkPainter();

  /// Bottom edge of the left half, from the outer tip to the center dip.
  static const List<(double, double)> _left = [
    (0.016, 0.26),
    (0.041, 0.38),
    (0.066, 0.45),
    (0.090, 0.48),
    (0.115, 0.489),
    (0.34, 0.489),
    (0.361, 0.504),
    (0.386, 0.55),
    (0.411, 0.634),
    (0.435, 0.763),
    (0.460, 0.939),
    (0.484, 0.992),
    (0.50, 1.0),
  ];

  Path _path(Size size) {
    final w = size.width;
    final h = size.height;
    final edge = <Offset>[
      for (final point in _left)
        Offset((1 - point.$1) * w, point.$2 * h),
      for (final point in _left.reversed.skip(1))
        Offset(point.$1 * w, point.$2 * h),
    ];

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(edge.first.dx, edge.first.dy);
    for (var i = 0; i < edge.length - 1; i++) {
      final current = edge[i];
      final next = edge[i + 1];
      path.quadraticBezierTo(
        current.dx,
        current.dy,
        (current.dx + next.dx) / 2,
        (current.dy + next.dy) / 2,
      );
    }
    path
      ..lineTo(0, 0)
      ..close();
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final path = _path(size);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.78),
        width: size.width * 0.42,
        height: size.height * 0.9,
      ),
      Paint()
        ..color = AppColors.navGlow
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.drawPath(path, Paint()..color = AppColors.tealMark);
  }

  @override
  bool shouldRepaint(covariant _ActiveMarkPainter oldDelegate) => false;
}
