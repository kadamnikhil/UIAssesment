import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:ui_assessment/constants/colors.dart';

class NumerologyCard extends StatefulWidget {
  final bool initiallyRevealed;

  const NumerologyCard({
    super.key,
    this.initiallyRevealed = false,
  });

  @override
  State<NumerologyCard> createState() => _NumerologyCardState();
}

class _NumerologyCardState extends State<NumerologyCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _revealController;

  late bool _isRevealed = widget.initiallyRevealed;
  static const double _restingRingTilt = 0.10;

  @override
  void initState() {
    super.initState();
    _revealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() => _isRevealed = true);
        }
      });
  }

  @override
  void dispose() {
    _revealController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (_isRevealed || _revealController.isAnimating) return;
    _revealController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      hint: _isRevealed
          ? 'Lucky number 5 revealed'
          : 'Double tap to reveal your lucky number',
      child: MouseRegion(
        cursor: _isRevealed ? SystemMouseCursors.basic : SystemMouseCursors.click,
        child: GestureDetector(
          key: const Key('numerology_card'),
          onTap: _handleTap,
          behavior: HitTestBehavior.opaque,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: AspectRatio(
              aspectRatio: 351 / 330,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final scale = constraints.maxWidth / 351.0;
                  return AnimatedBuilder(
                    animation: _revealController,
                    builder: (context, _) {
                      final double revealProgress;
                      final double orbitAngle;
                      final double ringTilt;
                      final double ringHighlightAngle;
                      final double floatOffset;
                      final double spherePulse;
                      final double glowIntensity;
                      final double fiveOpacity;
                      final double fiveScale;

                      if (_isRevealed) {
                        revealProgress = 0.0;
                        orbitAngle = 0.0;
                        ringTilt = _restingRingTilt;
                        ringHighlightAngle = 0.0;
                        floatOffset = 0.0;
                        spherePulse = 1.0;
                        glowIntensity = 0.0;
                        fiveOpacity = 1.0;
                        fiveScale = 1.0;
                      } else if (_revealController.value > 0) {
                        final t = _revealController.value;
                        final easeInOut = Curves.easeInOutCubic.transform(t);
                        revealProgress = t;
                        orbitAngle = 2 * math.pi * easeInOut;

                        if (t < 0.42) {
                          final p = Curves.easeInOutSine.transform(t / 0.42);
                          ringTilt =
                              _restingRingTilt + (-0.28 - _restingRingTilt) * p;
                        } else {
                          final p =
                              Curves.easeOutCubic.transform((t - 0.42) / 0.58);
                          ringTilt = -0.28 + (_restingRingTilt - (-0.28)) * p;
                        }

                        ringHighlightAngle = 2 * math.pi * easeInOut;
                        floatOffset = -3.0 * math.sin(math.pi * t);
                        spherePulse = 1.0 + 0.05 * math.sin(math.pi * t);
                        glowIntensity =
                            math.sin(math.pi * Curves.easeInOut.transform(t));

                        final fiveT = ((t - 0.30) / 0.65).clamp(0.0, 1.0);
                        fiveOpacity = Curves.easeInOut.transform(fiveT);
                        fiveScale = 0.32 +
                            (1.0 - 0.32) * Curves.easeOutBack.transform(fiveT);
                      } else {
                        // Initial starting phase: completely stationary until tapped
                        revealProgress = 0.0;
                        orbitAngle = 0.0;
                        ringTilt = _restingRingTilt;
                        ringHighlightAngle = 0.0;
                        floatOffset = 0.0;
                        spherePulse = 1.0;
                        glowIntensity = 0.0;
                        fiveOpacity = 0.0;
                        fiveScale = 0.32;
                      }

                      return Stack(
                        children: [
                          Positioned.fill(
                            child: RepaintBoundary(
                              child: CustomPaint(
                                painter: _NumerologyPainter(
                                  scale: scale,
                                  revealProgress: revealProgress,
                                  orbitAngle: orbitAngle,
                                  ringTilt: ringTilt,
                                  ringHighlightAngle: ringHighlightAngle,
                                  floatOffset: floatOffset,
                                  spherePulse: spherePulse,
                                  glowIntensity: glowIntensity,
                                  fiveOpacity: fiveOpacity,
                                  fiveScale: fiveScale,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 15 * scale,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Text(
                                'Lucky Number',
                                style: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 16.5 * scale,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.numerologyTitle,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 16 * scale,
                            right: 16 * scale,
                            top: 226 * scale,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Today’s guidance:',
                                  style: TextStyle(
                                    fontFamily: 'Outfit',
                                    fontSize: 15 * scale,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.numerologyInk,
                                  ),
                                ),
                                SizedBox(height: 6 * scale),
                                Text(
                                  'Stay open to unexpected opportunities. Trust your instincts, explore something new, and avoid overthinking your next move.',
                                  style: TextStyle(
                                    fontFamily: 'Outfit',
                                    fontSize: 13 * scale,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.numerologyHint,
                                    height: 1.38,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OuterDigitSpec {
  final String text;
  final double x;
  final double y;
  final double size;

  const _OuterDigitSpec(this.text, this.x, this.y, this.size);
}

class _InnerDigitSpec {
  final String text;
  final double angle;
  final double radius;
  final double tilt;
  final double size;
  final double opacity;

  const _InnerDigitSpec(
    this.text,
    this.angle,
    this.radius,
    this.tilt,
    this.size,
    this.opacity,
  );
}

class _NumerologyPainter extends CustomPainter {
  final double scale;
  final double revealProgress;
  final double orbitAngle;
  final double ringTilt;
  final double ringHighlightAngle;
  final double floatOffset;
  final double spherePulse;
  final double glowIntensity;
  final double fiveOpacity;
  final double fiveScale;

  const _NumerologyPainter({
    required this.scale,
    required this.revealProgress,
    required this.orbitAngle,
    required this.ringTilt,
    required this.ringHighlightAngle,
    required this.floatOffset,
    required this.spherePulse,
    required this.glowIntensity,
    required this.fiveOpacity,
    required this.fiveScale,
  });

  static const List<_OuterDigitSpec> _outerDigits = [
    _OuterDigitSpec('2', 52.0, 34.0, 18.0),
    _OuterDigitSpec('1', 89.0, 50.0, 25.0),
    _OuterDigitSpec('7', 17.5, 68.0, 40.0),
    _OuterDigitSpec('8', 73.5, 103.5, 18.5),
    _OuterDigitSpec('4', 29.5, 125.0, 25.0),
    _OuterDigitSpec('6', 81.0, 139.0, 42.0),
    _OuterDigitSpec('3', 228.5, 38.0, 42.0),
    _OuterDigitSpec('8', 298.5, 40.5, 18.5),
    _OuterDigitSpec('2', 282.0, 85.0, 25.5),
    _OuterDigitSpec('8', 327.5, 90.5, 18.5),
    _OuterDigitSpec('9', 251.0, 145.0, 42.0),
    _OuterDigitSpec('5', 318.8, 156.5, 18.0),
  ];

  static const List<_InnerDigitSpec> _innerDigits = [
    _InnerDigitSpec('3', -1.93, 31.8, -0.30, 14.5, 0.39),
    _InnerDigitSpec('6', -1.18, 31.2, 0.30, 14.5, 0.39),
    _InnerDigitSpec('4', -0.58, 33.2, -0.26, 14.5, 0.39),
    _InnerDigitSpec('7', 0.01, 30.5, -0.25, 14.5, 0.39),
    _InnerDigitSpec('2', 0.67, 32.5, 0.38, 14.5, 0.16),
    _InnerDigitSpec('8', 1.27, 33.0, 0.34, 14.5, 0.39),
    _InnerDigitSpec('1', 1.91, 32.8, -0.32, 14.5, 0.39),
    _InnerDigitSpec('7', 2.50, 35.5, -0.35, 14.5, 0.19),
    _InnerDigitSpec('2', 3.16, 33.5, 0.18, 14.5, 0.39),
    _InnerDigitSpec('9', -2.53, 32.8, 0.28, 14.5, 0.39),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final s = scale;
    final rect = Offset.zero & size;

    // Card background gradient
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.ringMonths, Colors.white],
        ).createShader(rect),
    );

    // Outer translucent numbers
    _drawOuterDigits(canvas, s);

    // Isometric pedestal cube
    _drawPedestalCube(canvas, s);

    // Sphere geometry
    final sphereCenter = Offset(176.547 * s, (93.5 + floatOffset) * s);
    final sphereRadius = 44.5 * s * spherePulse;

    // Soft glowing aura behind sphere during reveal animation
    if (glowIntensity > 0.001) {
      final auraRadius = sphereRadius * (1.55 + 0.16 * glowIntensity);
      canvas.drawCircle(
        sphereCenter,
        auraRadius,
        Paint()
          ..shader = RadialGradient(
            colors: [
              AppColors.numerologyGlow.withValues(alpha: 0.42 * glowIntensity),
              AppColors.numerologyGlow.withValues(alpha: 0.0),
            ],
            stops: const [0.45, 1.0],
          ).createShader(
            Rect.fromCircle(center: sphereCenter, radius: auraRadius),
          ),
      );
    }

    // Ring back arc (behind sphere)
    _drawOrbitalRing(canvas, s, sphereCenter, backHalf: true);

    // 3D Sphere base
    final sphereRect =
        Rect.fromCircle(center: sphereCenter, radius: sphereRadius);
    canvas.drawCircle(
      sphereCenter,
      sphereRadius,
      Paint()
        ..shader = const RadialGradient(
          colors: [AppColors.numerologyGlow, AppColors.numerologyTitle],
        ).createShader(sphereRect),
    );

    // Inner glow highlight on sphere during reveal
    if (glowIntensity > 0.001) {
      canvas.drawCircle(
        sphereCenter,
        sphereRadius,
        Paint()
          ..shader = RadialGradient(
            colors: [
              Colors.white.withValues(alpha: 0.32 * glowIntensity),
              AppColors.numerologyGlow.withValues(alpha: 0.14 * glowIntensity),
              Colors.transparent,
            ],
            stops: const [0.0, 0.55, 1.0],
          ).createShader(sphereRect),
      );
    }

    // Clipped contents inside the sphere: orbiting inner digits + revealed "5"
    canvas.save();
    canvas.clipPath(Path()..addOval(sphereRect));
    _drawInnerDigits(canvas, s, sphereCenter, spherePulse);
    if (fiveOpacity > 0.001) {
      _drawNumberFive(canvas, s, sphereCenter, glowIntensity);
    }
    canvas.restore();

    // Ring front arc (in front of sphere)
    _drawOrbitalRing(canvas, s, sphereCenter, backHalf: false);
  }

  void _drawOuterDigits(Canvas canvas, double s) {
    for (var i = 0; i < _outerDigits.length; i++) {
      final d = _outerDigits[i];
      double offsetX = 0.0;
      double offsetY = 0.0;
      double digitScale = 1.0;
      double alpha = 0.24;

      if (revealProgress > 0.0) {
        final stagger = (i % 5) * 0.055;
        final localT =
            ((revealProgress - stagger) / (1.0 - stagger)).clamp(0.0, 1.0);
        final wave = math.sin(math.pi * localT);
        final dx = d.x - 176.547;
        final dy = d.y - 93.5;
        final dist = math.sqrt(dx * dx + dy * dy);
        final ux = dist > 0 ? dx / dist : 0.0;
        final uy = dist > 0 ? dy / dist : 0.0;

        offsetX = ux * 6.5 * wave * s;
        offsetY = (uy * 6.5 * wave - math.sin(localT * 2 * math.pi) * 3.5) * s;
        digitScale = 1.0 + 0.16 * wave;
        alpha = 0.24 + 0.30 * wave;
      }

      final tp = TextPainter(
        text: TextSpan(
          text: d.text,
          style: TextStyle(
            fontFamily: 'Outfit',
            fontSize: d.size * s,
            fontWeight: FontWeight.w600,
            height: 1.0,
            foreground: Paint()
              ..shader = LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.numerologyRingDark.withValues(alpha: alpha),
                  AppColors.numerologyRingLight.withValues(alpha: alpha),
                ],
              ).createShader(
                Rect.fromLTWH(0, 0, d.size * s, d.size * 1.15 * s),
              ),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      canvas.save();
      canvas.translate(
        d.x * s + offsetX + tp.width / 2,
        d.y * s + offsetY + tp.height / 2,
      );
      canvas.scale(digitScale);
      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();
      tp.dispose();
    }
  }

  void _drawPedestalCube(Canvas canvas, double s) {
    // Left face
    final leftPath = Path()
      ..moveTo(130 * s, 221.13 * s)
      ..lineTo(130.376 * s, 161.263 * s)
      ..lineTo(175 * s, 173.7 * s)
      ..lineTo(175 * s, 232 * s)
      ..close();
    canvas.drawPath(
      leftPath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.numerologyOrbit, Color(0x7376A7AB), Color(0x00FFFCF0)],
          stops: [0.0, 0.51, 0.96],
        ).createShader(
          Rect.fromLTWH(130 * s, 161.263 * s, 45 * s, 70.737 * s),
        ),
    );

    // Right face
    final rightPath = Path()
      ..moveTo(175 * s, 232 * s)
      ..lineTo(175 * s, 173.66 * s)
      ..lineTo(218.819 * s, 161.263 * s)
      ..lineTo(219 * s, 215.957 * s)
      ..close();
    canvas.drawPath(
      rightPath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.numerologyOrbit, Color(0x965B7576), Color(0x00FFFBEE)],
          stops: [0.03, 0.38, 1.0],
        ).createShader(
          Rect.fromLTWH(175 * s, 161.263 * s, 44 * s, 70.737 * s),
        ),
    );

    // Top diamond face
    final topPath = Path()
      ..moveTo(175.776 * s, 148 * s)
      ..lineTo(130 * s, 161.21 * s)
      ..lineTo(174.751 * s, 173.642 * s)
      ..lineTo(219 * s, 161.263 * s)
      ..close();
    canvas.drawPath(
      topPath,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.numerologyBandStart, AppColors.numerologyBandEnd],
        ).createShader(
          Rect.fromLTWH(130 * s, 148 * s, 89 * s, 25.642 * s),
        ),
    );
  }

  void _drawInnerDigits(
    Canvas canvas,
    double s,
    Offset sphereCenter,
    double pulse,
  ) {
    for (var i = 0; i < _innerDigits.length; i++) {
      final d = _innerDigits[i];
      final angle = d.angle + orbitAngle;
      final r = d.radius * s * pulse;
      final pos = Offset(
        sphereCenter.dx + r * math.cos(angle),
        sphereCenter.dy + r * math.sin(angle),
      );
      final digitRect = Rect.fromCenter(
        center: Offset.zero,
        width: d.size * s,
        height: d.size * 1.2 * s,
      );
      final tp = TextPainter(
        text: TextSpan(
          text: d.text,
          style: TextStyle(
            fontFamily: 'Outfit',
            fontSize: d.size * s,
            fontWeight: FontWeight.w500,
            foreground: Paint()
              ..shader = LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.numerologyTick.withValues(alpha: d.opacity),
                  AppColors.numerologyTickEnd.withValues(alpha: d.opacity),
                ],
              ).createShader(digitRect),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(d.tilt + math.sin(orbitAngle) * 0.22);
      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();
      tp.dispose();
    }
  }

  void _drawNumberFive(
    Canvas canvas,
    double s,
    Offset sphereCenter,
    double glow,
  ) {
    final tp = TextPainter(
      text: TextSpan(
        text: '5',
        style: TextStyle(
          fontFamily: 'Outfit',
          fontSize: 44 * s,
          fontWeight: FontWeight.w700,
          color: Colors.white.withValues(alpha: fiveOpacity),
          shadows: glow > 0.01
              ? [
                  Shadow(
                    color: Colors.white.withValues(alpha: 0.75 * glow),
                    blurRadius: 14 * s,
                  ),
                ]
              : null,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    canvas.save();
    canvas.translate(sphereCenter.dx, sphereCenter.dy + 0.5 * s);
    canvas.scale(fiveScale);
    tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
    canvas.restore();
    tp.dispose();
  }

  void _drawOrbitalRing(
    Canvas canvas,
    double s,
    Offset sphereCenter, {
    required bool backHalf,
  }) {
    final ringCenter =
        Offset(sphereCenter.dx - 1.5 * s, sphereCenter.dy + 4.5 * s);
    final rx = 67.5 * s;
    final ry = 17.2 * s;
    final ovalRect =
        Rect.fromCenter(center: Offset.zero, width: rx * 2, height: ry * 2);

    final startColorAngle = ringHighlightAngle;
    final gradBegin = Alignment(
      -0.75 * math.cos(startColorAngle) - 0.3 * math.sin(startColorAngle),
      0.75 * math.cos(startColorAngle),
    );
    final gradEnd = Alignment(
      0.75 * math.cos(startColorAngle) + 0.3 * math.sin(startColorAngle),
      -0.75 * math.cos(startColorAngle),
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = (backHalf ? 2.4 : 3.2) * s
      ..strokeCap = StrokeCap.round
      ..shader = LinearGradient(
        begin: gradBegin,
        end: gradEnd,
        colors: const [AppColors.ringMonths, AppColors.numerologyBase],
      ).createShader(ovalRect);

    canvas.save();
    canvas.translate(ringCenter.dx, ringCenter.dy);
    canvas.rotate(ringTilt);
    // Back half: pi -> 2*pi (top arc behind the sphere); Front half: 0 -> pi (bottom arc in front)
    final startAngle = backHalf ? math.pi : 0.0;
    canvas.drawArc(ovalRect, startAngle, math.pi, false, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _NumerologyPainter oldDelegate) {
    return oldDelegate.scale != scale ||
        oldDelegate.revealProgress != revealProgress ||
        oldDelegate.orbitAngle != orbitAngle ||
        oldDelegate.ringTilt != ringTilt ||
        oldDelegate.ringHighlightAngle != ringHighlightAngle ||
        oldDelegate.floatOffset != floatOffset ||
        oldDelegate.spherePulse != spherePulse ||
        oldDelegate.glowIntensity != glowIntensity ||
        oldDelegate.fiveOpacity != fiveOpacity ||
        oldDelegate.fiveScale != fiveScale;
  }
}
