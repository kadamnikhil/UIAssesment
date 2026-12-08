import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ui_assessment/screens/bottomNavigation.dart';
import 'package:ui_assessment/constants/colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int years = 22;
  int months = 9;
  int days = 20;
  int hours = 14;
  int minutes = 8;
  int seconds = 20;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _tick() {
    setState(() {
      seconds++;
      if (seconds < 60) return;
      seconds = 0;
      minutes++;
      if (minutes < 60) return;
      minutes = 0;
      hours++;
      if (hours < 24) return;
      hours = 0;
      days++;
      if (days <= 30) return;
      days = 1;
      months++;
      if (months <= 12) return;
      months = 1;
      years++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: AppColors.backgroundTop,
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(
              height: screenHeight * 0.48,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const CustomPaint(painter: _ZodiacBackgroundPainter()),
                  SafeArea(
                    bottom: false,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 10,
                          left: 24,
                          child: SvgPicture.asset(
                            "assets/images/background.svg",
                          ),
                        ),
                        Positioned.fill(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: _ConcentricDials(
                              years: years,
                              months: months,
                              days: days,
                              hours: hours,
                              minutes: minutes,
                              seconds: seconds,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 10,
                          left: 0,
                          right: 10,
                          child: _Header(
                            onProfileTap: () => {},
                            onNotificationTap: () => {},
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -1),
              child: const _HomeSheet(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const HomeBottomBar(selectedIndex: 0),
    );
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onProfileTap;
  final VoidCallback onNotificationTap;

  const _Header({required this.onProfileTap, required this.onNotificationTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Evening,',
                  style: TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    fontVariations: [FontVariation.weight(400)],
                    color: AppColors.greeting,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Saniya',
                  style: TextStyle(
                    fontFamily: 'Geist',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.greetingMuted,
                    height: 1.15,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Air  •  Mutable  •  Mercury',
                  style: TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    fontVariations: [FontVariation.weight(500)],
                    color: AppColors.greetingAccent,
                  ),
                ),
              ],
            ),
          ),
          _circleButton(Icons.person_outline_rounded, onProfileTap),
          const SizedBox(width: 12),
          _circleButton(Icons.notifications_none_rounded, onNotificationTap),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46,
        height: 46,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 22, color: AppColors.iconOnLight),
      ),
    );
  }
}

class _HomeSheet extends StatelessWidget {
  const _HomeSheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("GOAL'S", style: _sectionStyle),
          const SizedBox(height: 12),
          setGoalWidget(),
          const SizedBox(height: 28),
          geminiWidget(),
          const SizedBox(height: 28),
          const Text("TODAY'S NUMEROLOGY", style: _sectionStyle),
          const SizedBox(height: 12),
          const _NumerologyCard(),
          const SizedBox(height: 28),
          const Text('YOUR JOURNAL', style: _sectionStyle),
          const SizedBox(height: 14),
          const _JournalCard(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget setGoalWidget() {
    return SvgPicture.asset("assets/images/set_goal.svg");
  }

  Widget geminiWidget() {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 30),
          child: Stack(
            children: [
              Image.asset("assets/images/gemini_background_image.png"),
              Padding(
                padding: const EdgeInsets.fromLTRB(19, 17, 80, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Gemini",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "13 August 2026",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.43),
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      "Your natural curiosity is your strength today. Stay open to new ideas, but give yourself time to focus before making decisions.",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          right: 25,
          child: Image.asset("assets/images/gemini_sign.png"),
        ),
        Positioned(
          top: 0,
          left: 0,
          child: Text("TODAY'S HOROSCOPE", style: _sectionStyle),
        ),
      ],
    );
  }
}

class JournalEmptyWidget extends StatelessWidget {
  final VoidCallback? onWriteEntry;

  const JournalEmptyWidget({super.key, this.onWriteEntry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AspectRatio(
        aspectRatio: 0.87,
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFFFFEFA),
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(22),
              bottomRight: Radius.circular(22),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.13),
                blurRadius: 30,
                offset: const Offset(8, 12),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(22),
              bottomRight: Radius.circular(22),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;

                return Stack(
                  children: [
                    // Background
                    Positioned.fill(
                      child: Container(color: const Color(0xFFFFFEFA)),
                    ),

                    // Decorative background
                    Positioned.fill(
                      child: CustomPaint(painter: JournalEmptyPainter()),
                    ),

                    // Left book spine
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      width: w * 0.22,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xFFEEECE7),
                              Colors.white,
                              Color(0xFFD8D5CE),
                              Color(0xFFFFFEFA),
                            ],
                            stops: [0, 0.55, 0.85, 1],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.12),
                              blurRadius: 20,
                              offset: const Offset(8, 0),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Main content
                    Positioned(
                      left: w * 0.325,
                      right: w * 0.10,
                      top: h * 0.095,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Feather icon
                          Image.asset("assets/images/bookPenImage.png",height: 80),

                          SizedBox(height: h * 0.018),

                          // Heading
                          Text(
                            'Your Thoughts\nDeserves A Place',
                            style: TextStyle(
                              fontSize:22,
                              fontFamily: 'Satoshi',
                              fontWeight: FontWeight.w800,
                              height: 1.28,
                              color: const Color(0xFF191919),
                            ),
                          ),

                          SizedBox(height: h * 0.038),

                          // Description
                          Text(
                            'Start Your First Entry And Begin Your\n'
                            'Journalising Journey Today',
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: 'Geist',
                              height: 1.65,
                              fontWeight: FontWeight.w100,
                              color: const Color(0xFF555555),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Write entry button
                    Positioned(
                      left: w * 0.325,
                      right: w * 0.235,
                      top: h * 0.755,
                      height: h * 0.065,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF176A78), Color(0xFF55B9A8)],
                          ),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(40),
                            onTap: onWriteEntry,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.edit_square,
                                  color: Colors.white,
                                  size: w * 0.038,
                                ),
                                SizedBox(width: w * 0.025),
                                Text(
                                  'Write Your First Entry',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontFamily: 'Satoshi',
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// Decorative artwork painter
class JournalEmptyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB9D3D2).withOpacity(0.65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    final center = Offset(size.width * 0.90, size.height * 0.40);

    // Circular artwork
    for (int i = 0; i < 7; i++) {
      canvas.drawCircle(center, size.width * (0.145 + i * 0.012), paint);
    }

    // Inner circle
    final innerPaint = Paint()
      ..color = const Color(0xFFB7D0D0).withOpacity(0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.012;

    canvas.drawCircle(
      Offset(size.width * 0.88, size.height * 0.40),
      size.width * 0.065,
      innerPaint,
    );

    // Small circle
    canvas.drawCircle(
      Offset(size.width * 0.99, size.height * 0.36),
      size.width * 0.018,
      innerPaint,
    );

    // Diagonal line
    canvas.drawLine(
      Offset(size.width * 0.98, size.height * 0.18),
      Offset(size.width * 0.61, size.height * 0.94),
      paint,
    );

    // Constellation
    final points = [
      Offset(0.58, 0.68),
      Offset(0.59, 0.71),
      Offset(0.60, 0.74),
      Offset(0.65, 0.78),
      Offset(0.69, 0.80),
      Offset(0.74, 0.82),
      Offset(0.79, 0.84),
      Offset(0.75, 0.86),
      Offset(0.69, 0.87),
      Offset(0.64, 0.88),
      Offset(0.62, 0.94),
    ];

    final dotPaint = Paint()
      ..color = const Color(0xFFBDD5D4)
      ..style = PaintingStyle.fill;

    final path = Path();

    for (int i = 0; i < points.length; i++) {
      final p = Offset(size.width * points[i].dx, size.height * points[i].dy);

      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }

      canvas.drawCircle(p, i == points.length - 1 ? 4.5 : 2.3, dotPaint);
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFBDD5D4)
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke,
    );

    // Stars
    _drawStar(canvas, Offset(size.width * 0.60, size.height * 0.42));

    _drawStar(canvas, Offset(size.width * 0.63, size.height * 0.53));

    _drawStar(canvas, Offset(size.width * 0.79, size.height * 0.84));

    _drawStar(canvas, Offset(size.width * 0.65, size.height * 0.88));
  }

  void _drawStar(Canvas canvas, Offset center) {
    final paint = Paint()
      ..color = const Color(0xFFBDD5D4)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(center.dx, center.dy - 8)
      ..lineTo(center.dx + 2, center.dy - 2)
      ..lineTo(center.dx + 8, center.dy)
      ..lineTo(center.dx + 2, center.dy + 2)
      ..lineTo(center.dx, center.dy + 8)
      ..lineTo(center.dx - 2, center.dy + 2)
      ..lineTo(center.dx - 8, center.dy)
      ..lineTo(center.dx - 2, center.dy - 2)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant JournalEmptyPainter oldDelegate) {
    return false;
  }
}

const _sectionStyle = TextStyle(
  fontFamily: 'Geist',
  fontSize: 16,
  fontWeight: FontWeight.w600,
  color: AppColors.sectionLabel,
  letterSpacing: 0.6,
);

class _NumerologyCard extends StatefulWidget {
  const _NumerologyCard();

  @override
  State<_NumerologyCard> createState() => _NumerologyCardState();
}

class _NumerologyCardState extends State<_NumerologyCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _revealController;

  bool _isRevealed = false;
  static const double _restingRingTilt = 0.10;

  @override
  void initState() {
    super.initState();
    _revealController =
        AnimationController(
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
        cursor: _isRevealed
            ? SystemMouseCursors.basic
            : SystemMouseCursors.click,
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
                          final p = Curves.easeOutCubic.transform(
                            (t - 0.42) / 0.58,
                          );
                          ringTilt = -0.28 + (_restingRingTilt - (-0.28)) * p;
                        }

                        ringHighlightAngle = 2 * math.pi * easeInOut;
                        floatOffset = -3.0 * math.sin(math.pi * t);
                        spherePulse = 1.0 + 0.05 * math.sin(math.pi * t);
                        glowIntensity = math.sin(
                          math.pi * Curves.easeInOut.transform(t),
                        );

                        final fiveT = ((t - 0.30) / 0.65).clamp(0.0, 1.0);
                        fiveOpacity = Curves.easeInOut.transform(fiveT);
                        fiveScale =
                            0.32 +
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
      canvas.drawCircle(
        sphereCenter,
        sphereRadius * (1.28 + 0.14 * glowIntensity),
        Paint()
          ..color = const Color(
            0xFF87DBEA,
          ).withValues(alpha: 0.42 * glowIntensity)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 18 * s),
      );
    }

    // Ring back arc (behind sphere)
    _drawOrbitalRing(canvas, s, sphereCenter, backHalf: true);

    // 3D Sphere base
    final sphereRect = Rect.fromCircle(
      center: sphereCenter,
      radius: sphereRadius,
    );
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
        final localT = ((revealProgress - stagger) / (1.0 - stagger)).clamp(
          0.0,
          1.0,
        );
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
              ..shader =
                  LinearGradient(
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
          colors: [
            AppColors.numerologyOrbit,
            Color(0x7376A7AB),
            Color(0x00FFFCF0),
          ],
          stops: [0.0, 0.51, 0.96],
        ).createShader(Rect.fromLTWH(130 * s, 161.263 * s, 45 * s, 70.737 * s)),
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
          colors: [
            AppColors.numerologyOrbit,
            Color(0x965B7576),
            Color(0x00FFFBEE),
          ],
          stops: [0.03, 0.38, 1.0],
        ).createShader(Rect.fromLTWH(175 * s, 161.263 * s, 44 * s, 70.737 * s)),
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
        ).createShader(Rect.fromLTWH(130 * s, 148 * s, 89 * s, 25.642 * s)),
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
  }

  void _drawOrbitalRing(
    Canvas canvas,
    double s,
    Offset sphereCenter, {
    required bool backHalf,
  }) {
    final ringCenter = Offset(
      sphereCenter.dx - 1.5 * s,
      sphereCenter.dy + 4.5 * s,
    );
    final rx = 67.5 * s;
    final ry = 17.2 * s;
    final ovalRect = Rect.fromCenter(
      center: Offset.zero,
      width: rx * 2,
      height: ry * 2,
    );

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

class _JournalCard extends StatefulWidget {
  const _JournalCard();
  @override
  State<_JournalCard> createState() => _JournalCardState();
}

class _JournalCardState extends State<_JournalCard>
    with SingleTickerProviderStateMixin {
  static const double _bookWidth = 363;
  static const double _bookHeight = 418;

  late final AnimationController _flip;
  bool _hidden = false;

  @override
  void initState() {
    super.initState();
    _flip = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..addStatusListener((status) {
      if (status != AnimationStatus.completed || !mounted) return;
      setState(() => _hidden = true);
    });
  }

  @override
  void dispose() {
    _flip.dispose();
    super.dispose();
  }

  void _open() {
    if (_hidden || _flip.isAnimating || _flip.value > 0) return;
    _flip.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _bookWidth),
        child: AspectRatio(
          aspectRatio: _bookWidth / _bookHeight,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const JournalEmptyWidget(),
              if (!_hidden)
                AnimatedBuilder(
                  animation: _flip,
                  builder: (context, child) {
                    final t = Curves.easeInOutCubic.transform(_flip.value);
                    final angle = t * (math.pi / 2);
                    return ClipRect(
                      child: Transform(
                        alignment: Alignment.centerLeft,
                        filterQuality: FilterQuality.medium,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.0015)
                          ..rotateY(angle),
                        child: child,
                      ),
                    );
                  },
                  child: GestureDetector(
                    onTap: _open,
                    child: Image.asset(
                      'assets/images/journalbook.png',
                      fit: BoxFit.fill,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DialTrack {
  final String label;
  final Color color;
  final double inner;
  final double outer;
  final int value;
  final int min;
  final int max;
  final double spacingDeg;
  final double activeSize;
  final double sideSize;
  final double labelSize;

  const _DialTrack({
    required this.label,
    required this.color,
    required this.inner,
    required this.outer,
    required this.value,
    required this.min,
    required this.max,
    required this.spacingDeg,
    required this.activeSize,
    required this.sideSize,
    required this.labelSize,
  });

  double get mid => (inner + outer) / 2;
}

class _ConcentricDials extends StatelessWidget {
  final int years;
  final int months;
  final int days;
  final int hours;
  final int minutes;
  final int seconds;

  const _ConcentricDials({
    required this.years,
    required this.months,
    required this.days,
    required this.hours,
    required this.minutes,
    required this.seconds,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;
        final center = Offset(width * 1.05, height * 0.96);
        final scale = (width / 375.0).clamp(0.85, 1.35);
        final thickness = 48.0 * scale;
        final r0 = 42.0 * scale;
        final r1 = r0 + thickness;
        final r2 = r1 + thickness;
        final r3 = r2 + thickness;
        final r4 = r3 + thickness;
        final r5 = r4 + thickness;
        final r6 = r5 + thickness;

        // Outer ring (Yrs) is the largest type. Each ring inward gets smaller,
        // so Sec is the smallest.
        final tracks = <_DialTrack>[
          _DialTrack(
            label: 'Yrs',
            color: AppColors.ringYears,
            inner: r5,
            outer: r6,
            value: years,
            min: 1,
            max: 120,
            spacingDeg: 10,
            activeSize: 24 * scale,
            sideSize: 18 * scale,
            labelSize: 15 * scale,
          ),
          _DialTrack(
            label: 'Mm',
            color: AppColors.ringMonths,
            inner: r4,
            outer: r5,
            value: months,
            min: 1,
            max: 12,
            spacingDeg: 11.5,
            activeSize: 22 * scale,
            sideSize: 16.5 * scale,
            labelSize: 14 * scale,
          ),
          _DialTrack(
            label: 'Days',
            color: AppColors.ringDays,
            inner: r3,
            outer: r4,
            value: days,
            min: 1,
            max: 31,
            spacingDeg: 11,
            activeSize: 20 * scale,
            sideSize: 15 * scale,
            labelSize: 13 * scale,
          ),
          _DialTrack(
            label: 'Hrs',
            color: AppColors.ringHours,
            inner: r2,
            outer: r3,
            value: hours,
            min: 0,
            max: 23,
            spacingDeg: 11.5,
            activeSize: 18 * scale,
            sideSize: 13.5 * scale,
            labelSize: 12 * scale,
          ),
          _DialTrack(
            label: 'Mins',
            color: AppColors.ringMinutes,
            inner: r1,
            outer: r2,
            value: minutes,
            min: 0,
            max: 59,
            spacingDeg: 12,
            activeSize: 16 * scale,
            sideSize: 12 * scale,
            labelSize: 11 * scale,
          ),
          _DialTrack(
            label: 'Sec',
            color: AppColors.ringSeconds,
            inner: r0,
            outer: r1,
            value: seconds,
            min: 0,
            max: 59,
            spacingDeg: 12.5,
            activeSize: 14 * scale,
            sideSize: 10.5 * scale,
            labelSize: 10 * scale,
          ),
        ];

        return CustomPaint(
          size: Size(width, height),
          painter: _DialPainter(center: center, tracks: tracks),
        );
      },
    );
  }
}

class _DialPainter extends CustomPainter {
  final Offset center;
  final List<_DialTrack> tracks;

  _DialPainter({required this.center, required this.tracks});

  static const double _focal = -135.0 * math.pi / 180.0;

  @override
  void paint(Canvas canvas, Size size) {
    final centerDisk = tracks.last;
    canvas.drawCircle(
      center,
      centerDisk.inner,
      Paint()..color = centerDisk.color,
    );

    for (final track in tracks) {
      final ring = Path.combine(
        PathOperation.difference,
        Path()..addOval(Rect.fromCircle(center: center, radius: track.outer)),
        Path()..addOval(Rect.fromCircle(center: center, radius: track.inner)),
      );
      canvas.drawPath(ring, Paint()..color = track.color);
      _drawNumbers(canvas, size, track);
      _drawLabel(canvas, size, track);
    }
  }

  void _drawNumbers(Canvas canvas, Size size, _DialTrack track) {
    final spacing = track.spacingDeg * math.pi / 180.0;
    const window = 5;

    for (var offset = -window; offset <= window; offset++) {
      var value = track.value + offset;
      final span = track.max - track.min + 1;
      while (value < track.min) {
        value += span;
      }
      while (value > track.max) {
        value -= span;
      }

      final angle = _focal - (offset * spacing);
      final x = center.dx + track.mid * math.cos(angle);
      final y = center.dy + track.mid * math.sin(angle);
      final labelTop = size.height - 8 - track.labelSize;
      if (x < -40 || x > size.width + 40 || y < -40 || y >= labelTop) {
        continue;
      }

      final focused = offset == 0;
      final painter = TextPainter(
        text: TextSpan(
          text: '$value',
          style: TextStyle(
            fontFamily: 'Outfit',
            fontSize: focused ? track.activeSize : track.sideSize,
            fontWeight: focused ? FontWeight.w800 : FontWeight.w600,
            color: const Color(
              0xFF181B1C,
            ).withValues(alpha: focused ? 1 : 0.38),
            letterSpacing: -0.4,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(angle + math.pi / 2);
      painter.paint(canvas, Offset(-painter.width / 2, -painter.height / 2));
      canvas.restore();
    }
  }

  void _drawLabel(Canvas canvas, Size size, _DialTrack track) {
    final labelY = size.height - 8;
    final dy = labelY - center.dy;
    final r = track.mid;
    final labelX = r * r > dy * dy
        ? center.dx - math.sqrt(r * r - dy * dy)
        : center.dx - r;

    final painter = TextPainter(
      text: TextSpan(
        text: track.label,
        style: TextStyle(
          fontFamily: 'Outfit',
          fontSize: track.labelSize,
          fontWeight: FontWeight.w700,
          color: AppColors.dialLabel,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    painter.paint(
      canvas,
      Offset(labelX - painter.width / 2, labelY - painter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant _DialPainter oldDelegate) => true;
}

class _ZodiacBackgroundPainter extends CustomPainter {
  const _ZodiacBackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.backgroundTop,
            AppColors.backgroundMid,
            AppColors.backgroundBottom,
          ],
          stops: [0, 0.45, 1],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
 