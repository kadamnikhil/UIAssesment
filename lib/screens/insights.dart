import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:ui_assessment/screens/bottomNavigation.dart';
import 'package:ui_assessment/widgets/numerology_card.dart';
import 'package:ui_assessment/widgets/star_divider.dart';
import 'package:ui_assessment/constants/colors.dart';

class InsightsPage extends StatefulWidget {
  const InsightsPage({super.key});

  @override
  State<InsightsPage> createState() => _InsightsPageState();
}

class _InsightsPageState extends State<InsightsPage> {
  static const _scopes = [
    'YESTERDAY',
    'TODAY',
    'TOMORROW',
    'WEEK',
    'MONTH',
    'YEAR',
  ];

  static const _scopeContent = <String, _ScopeInsights>{
    'YESTERDAY': _ScopeInsights(
      focusLabel: 'Focus of the day: ',
      focusValue: 'Reflection',
      horoscopeTitle: "Your yesterday's horoscope",
      horoscopeBody:
          'You moved through moments that asked for patience and quiet clarity. Trust what felt aligned yesterday and let lingering doubts fade gently.',
      direction: 'East',
      colour: 'Sage',
      funFact:
          "Leo is ruled by the Sun ☀️, which is why it's traditionally associated with confidence, creativity, warmth, and a natural desire to shine.",
    ),
    'TODAY': _ScopeInsights(
      focusLabel: 'Focus of the day: ',
      focusValue: 'Career',
      horoscopeTitle: "Your today's horoscope",
      horoscopeBody:
          'Give yourself time to heal and focus on your well-being today. Avoid unhealthy habits and choose nourishing foods. Stay patient—positive career opportunities are on the way, while love brings warmth and connection.',
      direction: 'North',
      colour: 'Pink',
      funFact:
          "Leo is ruled by the Sun ☀️, which is why it's traditionally associated with confidence, creativity, warmth, and a natural desire to shine.",
    ),
    'TOMORROW': _ScopeInsights(
      focusLabel: 'Focus of tomorrow: ',
      focusValue: 'Clarity',
      horoscopeTitle: "Your tomorrow's horoscope",
      horoscopeBody:
          'A fresh conversation opens a promising door tomorrow. Keep your schedule light in the morning so you can respond thoughtfully when inspiration strikes.',
      direction: 'North-East',
      colour: 'Gold',
      funFact:
          "Leo is ruled by the Sun ☀️, which is why it's traditionally associated with confidence, creativity, warmth, and a natural desire to shine.",
    ),
    'WEEK': _ScopeInsights(
      focusLabel: 'Focus of the week: ',
      focusValue: 'Balance',
      horoscopeTitle: "Your week's horoscope",
      horoscopeBody:
          'Steady progress beats rushed decisions this week. Carve out space for creative work mid-week and reconnect with someone who uplifts your spirit.',
      direction: 'North',
      colour: 'Teal',
      funFact:
          "Leo is ruled by the Sun ☀️, which is why it's traditionally associated with confidence, creativity, warmth, and a natural desire to shine.",
    ),
    'MONTH': _ScopeInsights(
      focusLabel: 'Focus of the month: ',
      focusValue: 'Growth',
      horoscopeTitle: "Your month's horoscope",
      horoscopeBody:
          'This month rewards consistency and authentic self-expression. Long-term intentions gain momentum as you align daily habits with your bigger vision.',
      direction: 'West',
      colour: 'Amber',
      funFact:
          "Leo is ruled by the Sun ☀️, which is why it's traditionally associated with confidence, creativity, warmth, and a natural desire to shine.",
    ),
    'YEAR': _ScopeInsights(
      focusLabel: 'Focus of the year: ',
      focusValue: 'Purpose',
      horoscopeTitle: "Your year's horoscope",
      horoscopeBody:
          'A transformative year invites deeper self-trust and bold creative leadership. Embrace new chapters with grounded confidence and an open heart.',
      direction: 'North',
      colour: 'Pink',
      funFact:
          "Leo is ruled by the Sun ☀️, which is why it's traditionally associated with confidence, creativity, warmth, and a natural desire to shine.",
    ),
  };

  late final ScrollController _scopeScrollController;
  String _scope = 'TODAY';

  @override
  void initState() {
    super.initState();
    _scopeScrollController = ScrollController(initialScrollOffset: 44);
  }

  @override
  void dispose() {
    _scopeScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = _scopeContent['TODAY']!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            left: 0,
            height: MediaQuery.sizeOf(context).height * 0.58,
            child: const IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.topRight,
                    radius: 1.25,
                    colors: [
                      Color(0xFFD4E8EC),
                      Color(0xFFD4E8EC),
                      Color.fromARGB(255, 238, 231, 204),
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
              padding: const EdgeInsets.only(bottom: 12),
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(24, 6, 24, 0),
                  child: Text(
                    'Insights',
                    style: TextStyle(
                      fontFamily: 'Geist',
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: SingleChildScrollView(
                    controller: _scopeScrollController,
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0; i < _scopes.length; i++) ...[
                          _ScopeChip(
                            label: _scopes[i],
                            selected: _scopes[i] == _scope,
                            onTap: () {},
                          ),
                          if (i != _scopes.length - 1)
                            const Padding(
                              padding: EdgeInsets.only(top: 1),
                              child: Text(
                                '•',
                                style: TextStyle(
                                  color: AppColors.textHint,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Center(
                  child: Column(
                    children: [
                      Text(
                        'Gilli Gaurav Singh',
                        style: TextStyle(
                          fontFamily: 'Geist',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textBlack,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'You • Sept 22, 2001',
                        style: TextStyle(
                          fontFamily: 'Satoshi',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          fontVariations: const [FontVariation.weight(400)],
                          color: AppColors.textBlack,
                        ),
                      ),
                    ],
                  ),
                ),
                const _Chart(),
                const StarDivider(),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'ASTROLOGY',
                    style: TextStyle(
                      fontFamily: 'Geist',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.sectionLabel,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: _FocusCard(
                    label: data.focusLabel,
                    value: data.focusValue,
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: _HoroscopeCard(
                    title: data.horoscopeTitle,
                    body: data.horoscopeBody,
                  ),
                ),
                const SizedBox(height: 22),
                _DirectionRow(direction: data.direction, colour: data.colour),
                const SizedBox(height: 22),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: _FunFactsCard(fact: data.funFact),
                ),
                const SizedBox(height: 26),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'NUMEROLOGY',
                    style: TextStyle(
                      fontFamily: 'Geist',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.sectionLabel,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: NumerologyCard(initiallyRevealed: true),
                ),
                const SizedBox(height: 6),
                const _DestinyCard(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const HomeBottomBar(selectedIndex: 2),
    );
  }
}

class _ScopeInsights {
  final String focusLabel;
  final String focusValue;
  final String horoscopeTitle;
  final String horoscopeBody;
  final String direction;
  final String colour;
  final String funFact;

  const _ScopeInsights({
    required this.focusLabel,
    required this.focusValue,
    required this.horoscopeTitle,
    required this.horoscopeBody,
    required this.direction,
    required this.colour,
    required this.funFact,
  });
}

class _ScopeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ScopeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 14,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: 0.6,
                color: selected ? AppColors.tealDeep : AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              width: 46,
              height: 4,
              child: selected
                  ? Image.asset(
                      'assets/images/underline.png',
                      width: 46,
                      height: 3,
                      fit: BoxFit.contain,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _Chart extends StatelessWidget {
  const _Chart();

  @override
  Widget build(BuildContext context) {
    const chartSize = 310.0;
    const cx = chartSize / 2;
    const cy = 142.0;
    // Chips sit on the outer ring, not on the wheel.
    const orbit = 134.0;
    const chip = 16.0;

    return Center(
      
      child: SizedBox(
        width: chartSize,
        height: 335,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Positioned.fill(
              child: CustomPaint(
                painter: _RingsPainter(cx: cx, cy: cy),
              ),
            ),
            Positioned(
              left: cx - 102.5,
              top: cy - 101,
              child: Image.asset(
                'assets/images/chart_wheel.png',
                width: 205,
                height: 202,
                fit: BoxFit.contain,
              ),
            ),
            Positioned(
              left: cx - 55,
              top: cy - 64,
              child: Image.asset(
                'assets/images/leo_lion_hires.png',
                width: 110,
                height: 112,
                fit: BoxFit.contain,
              ),
            ),
            const Positioned(
              left: 0,
              top: 14,
              child: _SignLabel(
                name: 'Cancer',
                caption: 'Sun sign',
                asset: 'assets/images/zodiac_cancer_icon.png',
                iconFirst: true,
              ),
            ),
            const Positioned(
              right: 0,
              top: 14,
              child: _SignLabel(
                name: 'Leo',
                caption: 'Moon sign',
                asset: 'assets/images/zodiac_leo_icon.png',
                iconFirst: false,
              ),
            ),
            Positioned(
              left: cx - (orbit * math.cos(25 * math.pi / 180)) - chip,
              top: cy - (orbit * math.sin(25 * math.pi / 180)) - chip,
              child: const _AssetChip('assets/images/chip_cancer.png', '♋'),
            ),
            Positioned(
              left: cx - (orbit * math.cos(38 * math.pi / 180)) - chip,
              top: cy + (orbit * math.sin(38 * math.pi / 180)) - chip,
              child: const _BadgeChip(
                background: AppColors.geminiChip,
                border: AppColors.geminiChipBorder,
                child: _GeminiChipIcon(),
              ),
            ),
            Positioned(
              left: cx + (orbit * math.cos(38 * math.pi / 180)) - chip,
              top: cy + (orbit * math.sin(38 * math.pi / 180)) - chip,
              child: const _BadgeChip(
                background: AppColors.ariesChip,
                border: AppColors.ariesChipBorder,
                child: CustomPaint(
                  size: Size(15, 15),
                  painter: _AriesIconPainter(),
                ),
              ),
            ),
            Positioned(
              left: cx + (orbit * math.cos(25 * math.pi / 180)) - chip,
              top: cy - (orbit * math.sin(25 * math.pi / 180)) - chip,
              child: const _AssetChip('assets/images/chip_taurus.png', '♉'),
            ),
            Positioned(
              left: cx - 25,
              top: cy + orbit - 25,
              child: Column(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const RadialGradient(
                        colors: [AppColors.leoChipStart, AppColors.leoChipEnd],
                      ),
                      border: Border.all(
                        color: AppColors.leoChipBorder,
                        width: 1.6,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                            0xFFEA580C,
                          ).withValues(alpha: 0.22),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Image.asset(
                      'assets/images/leo_lion.png',
                      width: 28,
                      height: 30,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Leo',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SignLabel extends StatelessWidget {
  final String name;
  final String caption;
  final String asset;
  final bool iconFirst;

  const _SignLabel({
    required this.name,
    required this.caption,
    required this.asset,
    required this.iconFirst,
  });

  @override
  Widget build(BuildContext context) {
    final icon = Image.asset(
      asset,
      width: 22,
      height: 22,
      errorBuilder: (_, _, _) => const SizedBox(width: 22, height: 22),
    );
    final text = Column(
      crossAxisAlignment: iconFirst
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        Text(
          name,
          style: const TextStyle(
            fontFamily: 'Outfit',
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          caption,
          style: const TextStyle(
            fontFamily: 'Outfit',
            fontSize: 11.5,
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: iconFirst
          ? [icon, const SizedBox(width: 6), text]
          : [text, const SizedBox(width: 6), icon],
    );
  }
}

class _AssetChip extends StatelessWidget {
  final String asset;
  final String fallback;

  const _AssetChip(this.asset, this.fallback);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Image.asset(
        asset,
        width: 32,
        height: 32,
        errorBuilder: (_, _, _) => Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.chipSurface,
            border: Border.all(color: AppColors.border),
          ),
          child: Text(fallback, style: const TextStyle(fontSize: 15)),
        ),
      ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  final Color background;
  final Color border;
  final Widget child;

  const _BadgeChip({
    required this.background,
    required this.border,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: background,
        border: Border.all(color: border, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _GeminiChipIcon extends StatelessWidget {
  const _GeminiChipIcon();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/chip_gemini.png',
      width: 17,
      height: 19,
      fit: BoxFit.contain,
    );
  }
}

class _AriesIconPainter extends CustomPainter {
  const _AriesIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.ariesStroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final cx = size.width / 2;
    final bottom = size.height * 0.88;

    final leftHorn = Path()
      ..moveTo(cx, bottom)
      ..cubicTo(
        cx - size.width * 0.04,
        size.height * 0.42,
        cx - size.width * 0.16,
        size.height * 0.12,
        cx - size.width * 0.36,
        size.height * 0.18,
      )
      ..quadraticBezierTo(
        cx - size.width * 0.46,
        size.height * 0.24,
        cx - size.width * 0.36,
        size.height * 0.38,
      );

    final rightHorn = Path()
      ..moveTo(cx, bottom)
      ..cubicTo(
        cx + size.width * 0.04,
        size.height * 0.42,
        cx + size.width * 0.16,
        size.height * 0.12,
        cx + size.width * 0.36,
        size.height * 0.18,
      )
      ..quadraticBezierTo(
        cx + size.width * 0.46,
        size.height * 0.24,
        cx + size.width * 0.36,
        size.height * 0.38,
      );

    canvas.drawPath(leftHorn, paint);
    canvas.drawPath(rightHorn, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FocusCard extends StatelessWidget {
  final String label;
  final String value;

  const _FocusCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.mintStart, AppColors.mintEnd],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.focusBorder, width: 1.1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            const Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: 145,
              child: CustomPaint(painter: _StonesPainter()),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: label,
                      style: const TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 15,
                        color: AppColors.focusLabel,
                      ),
                    ),
                    TextSpan(
                      text: value,
                      style: const TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.tealFocus,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HoroscopeCard extends StatelessWidget {
  final String title;
  final String body;

  const _HoroscopeCard({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.horoscopeFill,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.horoscopeBorder, width: 1.1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Positioned(
              right: -4,
              bottom: -6,
              width: 146,
              height: 116,
              child: Opacity(
                opacity: 0.78,
                child: Image.asset(
                  'assets/images/horoscope_chart_watermark.png',
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const SizedBox(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 22, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    body,
                    style: const TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 13,
                      height: 1.55,
                      color: AppColors.textBody,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DirectionRow extends StatelessWidget {
  final String direction;
  final String colour;

  const _DirectionRow({required this.direction, required this.colour});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _SymbolColumn(
              title: 'Favourable Direction',
              image: 'assets/images/compass_direction.png',
              value: direction,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _SymbolColumn(
              title: 'Lucky Colour',
              image: 'assets/images/lucky_clover.png',
              value: colour,
            ),
          ),
        ],
      ),
    );
  }
}

class _SymbolColumn extends StatelessWidget {
  final String title;
  final String image;
  final String value;

  const _SymbolColumn({
    required this.title,
    required this.image,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Outfit',
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Image.asset(
          image,
          width: (title == 'Favourable Direction') ? 99 : 75,
          height: (title == 'Favourable Direction') ? 116 : 116,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 24,
              height: 1.1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Color(0x99197A88)],
                ),
              ),
            ),
            const SizedBox(width: 5),
            Container(
              width: 3.5,
              height: 3.5,
              decoration: const BoxDecoration(
                color: AppColors.tealDirection,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 7),
            Text(
              value,
              style: const TextStyle(
                fontFamily: 'Outfit',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.tealDirection,
              ),
            ),
            const SizedBox(width: 7),
            Container(
              width: 3.5,
              height: 3.5,
              decoration: const BoxDecoration(
                color: AppColors.tealDirection,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 5),
            Container(
              width: 24,
              height: 1.1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0x99197A88), Colors.transparent],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FunFactsCard extends StatelessWidget {
  final String fact;

  const _FunFactsCard({required this.fact});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/fun_facts_bg.png',
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          top: 4,
          right: 112,
          child: IgnorePointer(
            child: Opacity(
              opacity: 0.9,
              child: Image.asset(
                'assets/images/cloud_outline_1.png',
                width: 70,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 4,
          left: 48,
          child: IgnorePointer(
            child: Opacity(
              opacity: 0.9,
              child: Image.asset(
                'assets/images/cloud_outline_2.png',
                width: 68,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 8,
          right: 8,
          child: IgnorePointer(
            child: Opacity(
              opacity: 0.9,
              child: Image.asset(
                'assets/images/cloud_outline_2.png',
                width: 74,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 22, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Fun Facts',
                style: TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                fact,
                style: const TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 12,
                  height: 2,
                  color: Color(0xFFF1F5F9),
                ),
              ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ],
    );
  }
}

class _DestinyCard extends StatelessWidget {
  const _DestinyCard();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/destiny_number_card.png',
      width: double.infinity,
      fit: BoxFit.fitWidth,
    );
  }
}

class _RingsPainter extends CustomPainter {
  final double cx;
  final double cy;

  const _RingsPainter({required this.cx, required this.cy});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(cx, cy);
    canvas.drawCircle(
      center,
      134,
      Paint()
        ..color = AppColors.ringGold.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    canvas.drawCircle(
      center,
      104,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.ringMint.withValues(alpha: 0.55),
            AppColors.ringMintSoft.withValues(alpha: 0.25),
            Colors.transparent,
          ],
          stops: const [0, 0.7, 1],
        ).createShader(Rect.fromCircle(center: center, radius: 104)),
    );
    canvas.drawCircle(
      center,
      102,
      Paint()
        ..color = AppColors.tealRing.withValues(alpha: 0.28)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant _RingsPainter oldDelegate) => false;
}

class _StonesPainter extends CustomPainter {
  const _StonesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final cloud1Center = Offset(size.width * 0.34, size.height * 0.28);
    final cloud1Rect = Rect.fromCenter(
      center: cloud1Center,
      width: 64,
      height: 28,
    );
    canvas.drawOval(
      cloud1Rect,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0x73FFFFFF), Color(0x00FFFFFF)],
        ).createShader(cloud1Rect),
    );

    final cloud2Center = Offset(size.width * 0.80, size.height * 0.24);
    final cloud2Rect = Rect.fromCenter(
      center: cloud2Center,
      width: 58,
      height: 26,
    );
    canvas.drawOval(
      cloud2Rect,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0x73FFFFFF), Color(0x00FFFFFF)],
        ).createShader(cloud2Rect),
    );

    final haloCenter = Offset(size.width * 0.66, size.height * 0.42);
    canvas.drawCircle(
      haloCenter,
      30,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0x99CDE4EA), Color(0x00CDE4EA)],
        ).createShader(Rect.fromCircle(center: haloCenter, radius: 30)),
    );

    final hill = Path()
      ..moveTo(0, size.height)
      ..quadraticBezierTo(
        size.width * 0.48,
        size.height * 0.56,
        size.width,
        size.height * 0.72,
      )
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(hill, Paint()..color = AppColors.stoneHill);

    final cx = size.width * 0.66;
    final bottom = Rect.fromCenter(
      center: Offset(cx, size.height * 0.75),
      width: 42,
      height: 19,
    );
    canvas.drawOval(bottom, Paint()..color = AppColors.stoneMid);
    canvas.drawOval(
      bottom,
      Paint()
        ..color = AppColors.stoneDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );

    final mid = Rect.fromCenter(
      center: Offset(cx, size.height * 0.52),
      width: 33,
      height: 15,
    );
    canvas.drawOval(mid, Paint()..color = AppColors.stoneFill);
    canvas.drawOval(
      mid,
      Paint()
        ..color = AppColors.stoneMid
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    final top = Rect.fromCenter(
      center: Offset(cx, size.height * 0.34),
      width: 24,
      height: 12,
    );
    canvas.drawOval(top, Paint()..color = AppColors.stoneTop);
    canvas.drawOval(
      top,
      Paint()
        ..color = AppColors.stoneTopStroke
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
