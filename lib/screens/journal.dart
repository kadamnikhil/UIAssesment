// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
                          fontVariations: const [FontVariation.weight(400)],
                          fontSize: 16,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Center(
                  child: Image.asset(
                    'assets/images/journalbook.png',
                    fit: BoxFit.contain,
                  ),
                ),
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
                          fontVariations: const [FontVariation.weight(500)],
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

const _hintStyle = TextStyle(
  fontFamily: 'Outfit',
  fontSize: 14,
  color: AppColors.textHint,
);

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
                    fontVariations: const [FontVariation.weight(700)],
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
                    fontVariations: const [FontVariation.weight(700)],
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
                    fontVariations: const [FontVariation.weight(500)],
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
                    fontVariations: const [FontVariation.weight(700)],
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
                    fontVariations: const [FontVariation.weight(400)],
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
                    fontVariations: const [FontVariation.weight(400)],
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
