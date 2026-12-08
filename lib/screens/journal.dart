import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:ui_assessment/screens/bottomNavigation.dart';
import 'package:ui_assessment/constants/colors.dart';

class JournalPage extends StatefulWidget {
  const JournalPage({super.key});

  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  String _month = 'Oct';
  late final PageController _monthPage = PageController(
    viewportFraction: 1 / 3,
    initialPage: _months.indexOf(_month),
  );

  @override
  void dispose() {
    _monthPage.dispose();
    super.dispose();
  }

  final List<_Entry> _entries = [
    const _Entry(
      '12',
      'Aug',
      'Mon',
      '06:30 PM',
      'A Day To Remember',
      'Today felt like a good day to slow down. I finally made time for something I had....',
    ),
    const _Entry(
      '10',
      'Aug',
      'Mon',
      '06:30 PM',
      'A Thought To Keep',
      "I'm learning to trust my own pace and enjoy the journey....",
    ),
    const _Entry(
      '9',
      'Aug',
      'Mon',
      '06:30 PM',
      'Something I Realized',
      'Small steps can still move me closer to where I want to be....',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.topRight,
                    radius: 1.25,
                    colors: [
                      Color.fromARGB(255, 238, 231, 204),
                      Color(0xFFD4E8EC),
                      Color.fromARGB(255, 255, 255, 255),
                      Color.fromARGB(255, 255, 255, 255),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(24, 8, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Journal',
                        style: TextStyle(
                          fontFamily: 'Geist',
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.3,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'A Space To Be You',
                        style: TextStyle(
                          fontFamily: 'Satoshi',
                          fontWeight: FontWeight.w400,
                          fontVariations: [FontVariation.weight(400)],
                          fontSize: 16,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const _JournalCoverFlip(),
                const SizedBox(height: 22),
                SizedBox(
                  height: 44,
                  child: PageView.builder(
                    controller: _monthPage,
                    itemCount: _months.length,
                    onPageChanged: (index) =>
                        setState(() => _month = _months[index]),
                    itemBuilder: (context, index) {
                      final month = _months[index];
                      return Center(
                        child: _MonthChip(
                          label: month,
                          selected: month == _month,
                          onTap: () {
                            _monthPage.animateToPage(
                              index,
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOut,
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 18),
                const _StarDivider(),
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: const [
                      Expanded(
                        child: Text(
                          'Recent Entries',
                          style: TextStyle(
                            fontFamily: 'Geist',
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ),
                      Text(
                        '+ Add Entry',
                        style: TextStyle(
                          fontFamily: 'Satoshi',
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          fontVariations: [FontVariation.weight(500)],
                          color: AppColors.tealLink,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      for (final entry in _entries) _EntryCard(entry: entry),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const HomeBottomBar(selectedIndex: 1),
    );
  }
}

class _Entry {
  final String day;
  final String month;
  final String weekday;
  final String time;
  final String title;
  final String body;

  const _Entry(
    this.day,
    this.month,
    this.weekday,
    this.time,
    this.title,
    this.body,
  );
}

class _MonthChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _MonthChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 45, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.tealDeep : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? AppColors.tealDeep : AppColors.border,
            width: 1.2,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.tealDeep.withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Outfit',
            fontSize: 14,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            color: selected ? Colors.white : AppColors.textSlate,
          ),
        ),
      ),
    );
  }
}

class _EntryCard extends StatelessWidget {
  final _Entry entry;

  const _EntryCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.fromLTRB(14, 16, 10, 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFFFFF), AppColors.journalCard],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.borderMint),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 58,
            child: Column(
              children: [
                Text(
                  entry.day,
                  style: const TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: AppColors.tealDate,
                    fontVariations: [FontVariation.weight(700)],
                    height: 1,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  entry.month,
                  style: const TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    fontVariations: [FontVariation.weight(700)],
                    height: 1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  entry.weekday,
                  style: const TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textCharcoal,
                    fontVariations: [FontVariation.weight(500)],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(width: 1, height: 72, color: AppColors.divider),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.2,
                    fontVariations: [FontVariation.weight(700)],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  entry.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                    height: 1.35,
                    fontVariations: [FontVariation.weight(400)],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  entry.time,
                  style: const TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textCharcoal,
                    fontVariations: [FontVariation.weight(400)],
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right,
            color: Color.fromARGB(255, 0, 0, 0),
            size: 22,
          ),
        ],
      ),
    );
  }
}

class _StarDivider extends StatelessWidget {
  const _StarDivider();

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
              : const [Colors.transparent, Color(0x221E6C75), AppColors.teal],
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
    final paint = Paint()..color = AppColors.teal;
    final cx = size.width / 2;
    final cy = size.height / 2;
    final path = Path()
      ..moveTo(cx, 0)
      ..quadraticBezierTo(cx, cy, size.width, cy)
      ..quadraticBezierTo(cx, cy, cx, size.height)
      ..quadraticBezierTo(cx, cy, 0, cy)
      ..quadraticBezierTo(cx, cy, cx, 0)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _JournalCoverFlip extends StatefulWidget {
  const _JournalCoverFlip();

  @override
  State<_JournalCoverFlip> createState() => _JournalCoverFlipState();
}

class _JournalCoverFlipState extends State<_JournalCoverFlip>
    with SingleTickerProviderStateMixin {
  static const double _bookWidth = 363;
  static const double _bookHeight = 418;

  late final AnimationController _flip;
  bool _hidden = false;

  @override
  void initState() {
    super.initState();
    _flip =
        AnimationController(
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
              const MemoryPageCard(),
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

class MemoryPageCard extends StatelessWidget {
  const MemoryPageCard({super.key});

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

                    // Decorative circles and constellation
                    Positioned.fill(
                      child: CustomPaint(painter: JournalDecorationPainter()),
                    ),

                    // Left book spine
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      width: w * 0.22,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFFEEECE7),
                              Colors.white,
                              const Color(0xFFD8D5CE),
                              const Color(0xFFF9F8F4),
                            ],
                            stops: const [0, 0.55, 0.85, 1],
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
                      right: w * 0.13,
                      top: h * 0.09,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Page 1',
                            style: TextStyle(
                              fontSize: 15,
                              fontFamily: 'Geist',
                              color: const Color(0xFF777777),
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          SizedBox(height: h * 0.040),

                          Text(
                            '12th August, 12:35 PM',
                            style: TextStyle(
                              fontSize: 11,
                              fontFamily: 'Geist',
                              color: const Color(0xFF159DB0),
                            ),
                          ),

                          SizedBox(height: h * 0.030),

                          Text(
                            'A Day To Remember',
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily: 'Satoshi',
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF191919),
                            ),
                          ),

                          SizedBox(height: h * 0.035),

                          Text(
                            'Today Felt Like A Good Day To Slow '
                            'Down. I Finally Made Time For '
                            'Something I Had Been Putting Off '
                            'For A While To Pause, Breathe, And '
                            'Simply Enjoy The Moment Without '
                            'Rushing To The Next Thing....',
                            style: TextStyle(
                              fontSize: 13,
                              fontFamily: 'Geist',
                              height: 1.55,
                              color: const Color(0xFF555555),
                            ),
                          ),

                          SizedBox(height: h * 0.15),

                          SizedBox(
                            width: 135,
                            height: h * 0.061,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF176A78),
                                    Color(0xFF55B9A8),
                                  ],
                                ),
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(40),
                                  onTap: () {
                                    debugPrint('Read More clicked');
                                  },
                                  child: Center(
                                    child: Text(
                                      'Read More',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontFamily: 'Geist',
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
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

class JournalDecorationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB9D3D2).withOpacity(0.65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    final center = Offset(size.width * 0.88, size.height * 0.49);

    // Large circular decorative lines
    for (int i = 0; i < 7; i++) {
      canvas.drawCircle(center, size.width * (0.145 + i * 0.012), paint);
    }

    // Inner circles
    final innerPaint = Paint()
      ..color = const Color(0xFFB7D0D0).withOpacity(0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.012;

    canvas.drawCircle(
      Offset(size.width * 0.88, size.height * 0.47),
      size.width * 0.065,
      innerPaint,
    );

    // Diagonal decorative lines
    canvas.drawLine(
      Offset(size.width * 0.77, size.height * 0.40),
      Offset(size.width * 0.61, size.height * 0.94),
      paint,
    );

    // Constellation points
    final points = [
      Offset(0.57, 0.70),
      Offset(0.58, 0.73),
      Offset(0.60, 0.76),
      Offset(0.66, 0.77),
      Offset(0.70, 0.81),
      Offset(0.74, 0.84),
      Offset(0.77, 0.88),
      Offset(0.67, 0.90),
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
        ..color = const Color(0xFFBDD5D4).withOpacity(0.8)
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke,
    );

    // Small stars
    _drawStar(canvas, Offset(size.width * 0.60, size.height * 0.61));
    _drawStar(canvas, Offset(size.width * 0.75, size.height * 0.85));
    _drawStar(canvas, Offset(size.width * 0.68, size.height * 0.92));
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
  bool shouldRepaint(covariant JournalDecorationPainter oldDelegate) {
    return false;
  }
}
