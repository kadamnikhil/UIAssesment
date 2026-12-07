import 'package:flutter/material.dart';
import 'package:ui_assessment/constants/colors.dart';

class StarDivider extends StatelessWidget {
  const StarDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _FadeLine(flip: false),
        SizedBox(width: 8),
        _Dot(),
        SizedBox(width: 8),
        CustomPaint(size: Size(13, 13), painter: _StarPainter()),
        SizedBox(width: 8),
        _Dot(),
        SizedBox(width: 8),
        _FadeLine(flip: true),
      ],
    );
  }
}

class _FadeLine extends StatelessWidget {
  final bool flip;

  const _FadeLine({required this.flip});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76,
      height: 1.2,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: flip
              ? const [AppColors.teal, Color(0x221E6C75), Colors.transparent]
              : const [
                  Colors.transparent,
                  Color(0x221E6C75),
                  AppColors.teal,
                ],
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 3.5,
      height: 3.5,
      decoration: const BoxDecoration(
        color: AppColors.teal,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _StarPainter extends CustomPainter {
  const _StarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final path = Path()
      ..moveTo(cx, 0)
      ..quadraticBezierTo(cx, cy, size.width, cy)
      ..quadraticBezierTo(cx, cy, cx, size.height)
      ..quadraticBezierTo(cx, cy, 0, cy)
      ..quadraticBezierTo(cx, cy, cx, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = AppColors.teal);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
