import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ui_assessment/screens/bottomNavigation.dart';
import 'package:ui_assessment/screens/journal.dart';
import 'package:ui_assessment/widgets/numerology_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: const Color(0xFF0F3A41),
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(
              height: screenHeight * 0.48,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const RepaintBoundary(
                    child: CustomPaint(painter: _ZodiacBackgroundPainter()),
                  ),
                  SafeArea(
                    bottom: false,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 10,
                          left: 24,
                          child: RepaintBoundary(
                            child: SvgPicture.asset('assets/images/background.svg'),
                          ),
                        ),
                        const Positioned.fill(
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 6),
                            child: RepaintBoundary(child: _ConcentricDials()),
                          ),
                        ),
                        Positioned(
                          top: 10,
                          left: 0,
                          right: 10,
                          child: _Header(
                            onProfileTap: () => _showProfile(context),
                            onNotificationTap: () => _showAlerts(context),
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

  void _showProfile(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Saniya', style: TextStyle(fontWeight: FontWeight.w700)),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Element: Air'),
            SizedBox(height: 6),
            Text('Modality: Mutable'),
            SizedBox(height: 6),
            Text('Ruling Planet: Mercury'),
            SizedBox(height: 6),
            Text('Sign: Gemini'),
          ],
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close'))],
      ),
    );
  }

  void _showAlerts(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Cosmic Alerts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 14),
            Text('Mercury Transit Active'),
            Text('Enhanced mental clarity and cosmic alignment.'),
            SizedBox(height: 10),
            Text('Life Milestone Approaching'),
            Text('22 Years, 10 Months cycle begins in 10 days.'),
          ],
        ),
      ),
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
                  style: TextStyle(fontFamily: 'Outfit', fontSize: 13, color: Color(0xFFA0C4C9)),
                ),
                SizedBox(height: 2),
                Text(
                  'Saniya',
                  style: TextStyle(fontFamily: 'Outfit', fontSize: 26, fontWeight: FontWeight.w700, color: Colors.white, height: 1.15),
                ),
                SizedBox(height: 4),
                Text(
                  'Air • Mutable • Mercury',
                  style: TextStyle(fontFamily: 'Outfit', fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF87B7BD)),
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
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: Icon(icon, size: 22, color: const Color(0xFF13444C)),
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
          const NumerologyCard(),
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
    return RepaintBoundary(
      child: SvgPicture.asset("assets/images/set_goal.svg"),
    );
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
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "13 August 2026",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.white.withValues(alpha: 0.43)),
                    ),
                    SizedBox(height: 14),
                    Text(
                      "Your natural curiosity is your strength today. Stay open to new ideas, but give yourself time to focus before making decisions.",
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(top: 0, right: 25, child: Image.asset("assets/images/gemini_sign.png")),
        Positioned(top: 0, left: 0, child: Text("TODAY'S HOROSCOPE", style: _sectionStyle)),
      ],
    );
  }
}

const _sectionStyle = TextStyle(fontFamily: 'Outfit', fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF8E989A), letterSpacing: 0.6);

class _GoalCard extends StatelessWidget {
  const _GoalCard();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = constraints.maxWidth / 326.0;
        final height = 176.0 * scale;
        return Container(
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(colors: [Color(0xFFEAF4F5), Color(0xFFD8EDF0)]),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  bottom: 0,
                  width: 326 * scale,
                  height: 88 * scale,
                  child: Image.asset('assets/images/Vector_1.png', fit: BoxFit.fill, errorBuilder: (_, _, _) => const SizedBox()),
                ),
                Positioned(
                  left: 92 * scale,
                  top: 42 * scale,
                  width: 172 * scale,
                  height: 66 * scale,
                  child: Image.asset('assets/images/Vector.png', fit: BoxFit.fill, errorBuilder: (_, _, _) => const SizedBox()),
                ),
                Positioned(
                  left: 210 * scale,
                  top: 14 * scale,
                  width: 24 * scale,
                  height: 30 * scale,
                  child: Image.asset('assets/images/flag.png', fit: BoxFit.contain, errorBuilder: (_, _, _) => const SizedBox()),
                ),
                Positioned(
                  left: 0,
                  bottom: 0,
                  width: 198 * scale,
                  height: 70 * scale,
                  child: Image.asset('assets/images/Vector_3.png', fit: BoxFit.fill, errorBuilder: (_, _, _) => const SizedBox()),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  width: 192 * scale,
                  height: 107 * scale,
                  child: Image.asset('assets/images/Vector_2.png', fit: BoxFit.fill, errorBuilder: (_, _, _) => const SizedBox()),
                ),
                Positioned(
                  top: 18 * scale,
                  left: 20 * scale,
                  child: Text(
                    'No Goals Yet',
                    style: TextStyle(fontFamily: 'Outfit', fontSize: 20 * scale, fontWeight: FontWeight.w800, color: const Color(0xFF111827)),
                  ),
                ),
                Positioned(
                  top: 48 * scale,
                  left: 20 * scale,
                  child: Text(
                    'Let your intentions guide\nyour journey.',
                    style: TextStyle(fontFamily: 'Outfit', fontSize: 13.5 * scale, color: const Color(0xFF374151), height: 1.25),
                  ),
                ),
                Positioned(
                  left: 18 * scale,
                  right: 18 * scale,
                  bottom: 14 * scale,
                  child: GestureDetector(
                    onTap: () => _createGoal(context),
                    child: Container(
                      height: 44 * scale,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.95), width: 1.5),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add, color: Colors.white, size: 18 * scale),
                          SizedBox(width: 6 * scale),
                          Text(
                            'Create Your Goal',
                            style: TextStyle(fontFamily: 'Outfit', fontSize: 15 * scale, fontWeight: FontWeight.w700, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

void _createGoal(BuildContext context) {
  final title = TextEditingController();
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.fromLTRB(24, 18, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create Your Goal',
              style: TextStyle(fontFamily: 'Outfit', fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF111827)),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: title,
              style: const TextStyle(fontFamily: 'Outfit', color: Color(0xFF111827)),
              decoration: const InputDecoration(hintText: 'What do you want to focus on?'),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFF14474D)),
                onPressed: () => Navigator.pop(context),
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      );
    },
  ).whenComplete(title.dispose);
}

class _HoroscopeCard extends StatelessWidget {
  const _HoroscopeCard();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 188,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 14, offset: const Offset(0, 4))],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              fit: StackFit.expand,
              children: [
                const DecoratedBox(
                  decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF0F3A41), Color(0xFF0A262C)])),
                ),
                Image.asset('assets/images/horoscope_bg.png', fit: BoxFit.cover, errorBuilder: (_, _, _) => const SizedBox()),
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 18, 20, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Gemini',
                        style: TextStyle(fontFamily: 'Outfit', fontSize: 21, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                      SizedBox(height: 2),
                      Text(
                        '13 August 2026',
                        style: TextStyle(fontFamily: 'Outfit', fontSize: 12.5, fontWeight: FontWeight.w500, color: Color(0xFF7CA6AC)),
                      ),
                      SizedBox(height: 12),
                      Expanded(
                        child: Text(
                          'Your natural curiosity is your strength today. Stay open to new ideas, but give yourself time to focus before making decisions.',
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontFamily: 'Outfit', fontSize: 13, color: Color(0xFFD4E8EB), height: 1.35),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Read more',
                              style: TextStyle(fontFamily: 'Outfit', fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF8BB5BB)),
                            ),
                            SizedBox(width: 4),
                            Icon(Icons.arrow_forward_ios_rounded, size: 11, color: Color(0xFF8BB5BB)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          right: 28,
          top: -12,
          width: 86,
          height: 72,
          child: Image.asset('assets/images/sign.png', fit: BoxFit.contain, errorBuilder: (_, _, _) => const SizedBox()),
        ),
      ],
    );
  }
}

class _JournalCard extends StatelessWidget {
  const _JournalCard();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth * 0.86).clamp(240.0, 320.0);
        return Center(
          child: GestureDetector(
            onTap: () {
              Navigator.of(context).pushReplacement(
                PageRouteBuilder(pageBuilder: (_, _, _) => const JournalPage(), transitionDuration: Duration.zero, reverseTransitionDuration: Duration.zero),
              );
            },
            child: RepaintBoundary(
              child: SvgPicture.asset(
                'assets/images/journal_image.svg',
                fit: BoxFit.contain,
              ),
            ),
            // Image.asset(
            //   'assets/images/journalbook.png',
            //   width: width,
            //   fit: BoxFit.contain,
            //   errorBuilder: (_, _, _) => const SizedBox(height: 180, child: Center(child: Text("SANIYA'S JOURNAL"))),
            // ),
          ),
        );
      },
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

class _ConcentricDials extends StatefulWidget {
  const _ConcentricDials();

  @override
  State<_ConcentricDials> createState() => _ConcentricDialsState();
}

class _ConcentricDialsState extends State<_ConcentricDials> {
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
    if (!mounted) return;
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
            color: const Color(0xFFFEFBEC),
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
            color: const Color(0xFFFEF2C2),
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
            color: const Color(0xFFDFD4AA),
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
            color: const Color(0xFF659BA5),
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
            color: const Color(0xFF84BAC4),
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
            color: const Color(0xFFA9D1D9),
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
          painter: _DialPainter(
            center: center,
            tracks: tracks,
            years: years,
            months: months,
            days: days,
            hours: hours,
            minutes: minutes,
            seconds: seconds,
          ),
        );
      },
    );
  }
}

class _DialPainter extends CustomPainter {
  final Offset center;
  final List<_DialTrack> tracks;
  final int years;
  final int months;
  final int days;
  final int hours;
  final int minutes;
  final int seconds;

  _DialPainter({
    required this.center,
    required this.tracks,
    required this.years,
    required this.months,
    required this.days,
    required this.hours,
    required this.minutes,
    required this.seconds,
  });

  static const double _focal = -135.0 * math.pi / 180.0;

  @override
  void paint(Canvas canvas, Size size) {
    final centerDisk = tracks.last;
    canvas.drawCircle(center, centerDisk.inner + 0.5, Paint()..color = centerDisk.color);

    for (final track in tracks) {
      canvas.drawCircle(
        center,
        track.mid,
        Paint()
          ..color = track.color
          ..style = PaintingStyle.stroke
          ..strokeWidth = (track.outer - track.inner) + 0.6,
      );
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
            color: const Color(0xFF181B1C).withValues(alpha: focused ? 1 : 0.38),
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
      painter.dispose();
    }
  }

  void _drawLabel(Canvas canvas, Size size, _DialTrack track) {
    final labelY = size.height - 8;
    final dy = labelY - center.dy;
    final r = track.mid;
    final labelX = r * r > dy * dy ? center.dx - math.sqrt(r * r - dy * dy) : center.dx - r;

    final painter = TextPainter(
      text: TextSpan(
        text: track.label,
        style: TextStyle(fontFamily: 'Outfit', fontSize: track.labelSize, fontWeight: FontWeight.w700, color: const Color(0xFF1E282A)),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    painter.paint(canvas, Offset(labelX - painter.width / 2, labelY - painter.height / 2));
    painter.dispose();
  }

  @override
  bool shouldRepaint(covariant _DialPainter oldDelegate) {
    return oldDelegate.center != center ||
        oldDelegate.seconds != seconds ||
        oldDelegate.minutes != minutes ||
        oldDelegate.hours != hours ||
        oldDelegate.days != days ||
        oldDelegate.months != months ||
        oldDelegate.years != years;
  }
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
          colors: [Color(0xFF0F3A41), Color(0xFF13454E), Color(0xFF0A262C)],
          stops: [0, 0.45, 1],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
