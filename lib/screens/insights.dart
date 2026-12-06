import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:ui_assessment/screens/bottomNavigation.dart';

class InsightsPage extends StatefulWidget {
  const InsightsPage({super.key});

  @override
  State<InsightsPage> createState() => _InsightsPageState();
}

class _InsightsPageState extends State<InsightsPage> {
  static const _scopes = ['YESTERDAY', 'TODAY', 'TOMORROW', 'WEEK', 'MONTH', 'YEAR'];
  String _scope = 'TODAY';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const Positioned.fill(child: CustomPaint(painter: _PageGlowPainter())),
          SafeArea(
            bottom: false,
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 28),
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(24, 6, 24, 0),
                  child: Text('Insights', style: TextStyle(fontFamily: 'Outfit', fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFF111827), letterSpacing: -0.3)),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 46,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: [
                      for (var i = 0; i < _scopes.length; i++) ...[
                        _ScopeChip(
                          label: _scopes[i],
                          selected: _scopes[i] == _scope,
                          onTap: () => setState(() => _scope = _scopes[i]),
                        ),
                        if (i != _scopes.length - 1)
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Text('•', style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 12, fontWeight: FontWeight.w700)),
                          ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Center(
                  child: Column(
                    children: [
                      Text('Gilli Gaurav Singh', style: TextStyle(fontFamily: 'Outfit', fontSize: 17, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                      SizedBox(height: 2),
                      Text('You • Sept 22, 2001', style: TextStyle(fontFamily: 'Outfit', fontSize: 13, color: Color(0xFF64748B))),
                    ],
                  ),
                ),
                const _Chart(),
                const _StarDivider(),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text('ASTROLOGY', style: TextStyle(fontFamily: 'Outfit', fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF8E989A), letterSpacing: 0.6)),
                ),
                const SizedBox(height: 12),
                const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: _FocusCard()),
                const SizedBox(height: 14),
                const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: _HoroscopeCard()),
                const SizedBox(height: 22),
                const _DirectionRow(),
                const SizedBox(height: 22),
                const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: _FunFactsCard()),
                const SizedBox(height: 26),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text('NUMEROLOGY', style: TextStyle(fontFamily: 'Outfit', fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF8E989A), letterSpacing: 0.6)),
                ),
                const SizedBox(height: 12),
                const Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: _LuckyCard()),
                const SizedBox(height: 8),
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

class _ScopeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ScopeChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 12,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: 0.6,
                color: selected ? const Color(0xFF14474D) : const Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 4),
            if (selected) ...[
              Container(width: 36, height: 2, decoration: BoxDecoration(color: const Color(0xFF14474D), borderRadius: BorderRadius.circular(1))),
              const SizedBox(height: 2),
              Container(width: 3, height: 3, decoration: const BoxDecoration(color: Color(0xFF14474D), shape: BoxShape.circle)),
            ],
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
    const size = 320.0;
    const cx = size / 2;
    const cy = 148.0;
    const orbit = 96.0;

    return Center(
      child: SizedBox(
        width: size,
        height: 330,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Positioned.fill(child: CustomPaint(painter: _RingsPainter(cx: cx, cy: cy))),
            Positioned(left: cx - 102, top: cy - 101, child: Image.asset('assets/images/chart_wheel.png', width: 205, height: 202, fit: BoxFit.contain)),
            Positioned(left: cx - 52, top: cy - 58, child: Image.asset('assets/images/leo_lion_hires.png', width: 104, height: 100, fit: BoxFit.contain)),
            const Positioned(left: 4, top: 16, child: _SignLabel(name: 'Cancer', caption: 'Sun sign', asset: 'assets/images/zodiac_cancer_icon.png', iconFirst: true)),
            const Positioned(right: 4, top: 16, child: _SignLabel(name: 'Leo', caption: 'Moon sign', asset: 'assets/images/zodiac_leo_icon.png', iconFirst: false)),
            Positioned(left: cx - orbit * math.cos(25 * math.pi / 180) - 17, top: cy - orbit * math.sin(25 * math.pi / 180) - 17, child: const _Chip('assets/images/chip_cancer.png', '♋')),
            Positioned(left: cx - orbit * math.cos(38 * math.pi / 180) - 17, top: cy + orbit * math.sin(38 * math.pi / 180) - 17, child: const _Chip('assets/images/chip_gemini.png', '♊')),
            Positioned(left: cx + orbit * math.cos(38 * math.pi / 180) - 17, top: cy + orbit * math.sin(38 * math.pi / 180) - 17, child: const _Chip('assets/images/chip_aries.png', '♈')),
            Positioned(left: cx + orbit * math.cos(25 * math.pi / 180) - 17, top: cy - orbit * math.sin(25 * math.pi / 180) - 17, child: const _Chip('assets/images/chip_taurus.png', '♉')),
            Positioned(
              left: cx - 26,
              top: cy + orbit - 24,
              child: Column(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const RadialGradient(colors: [Color(0xFFFFF7ED), Color(0xFFFED7AA)]),
                      border: Border.all(color: Colors.white, width: 2.5),
                      boxShadow: [BoxShadow(color: const Color(0xFFEA580C).withValues(alpha: 0.28), blurRadius: 10, offset: const Offset(0, 3))],
                    ),
                    child: const Text('♌', style: TextStyle(fontSize: 22, color: Color(0xFFEA580C))),
                  ),
                  const SizedBox(height: 3),
                  const Text('Leo', style: TextStyle(fontFamily: 'Outfit', fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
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

  const _SignLabel({required this.name, required this.caption, required this.asset, required this.iconFirst});

  @override
  Widget build(BuildContext context) {
    final icon = Image.asset(asset, width: 22, height: 22, errorBuilder: (_, _, _) => const SizedBox(width: 22, height: 22));
    final text = Column(
      crossAxisAlignment: iconFirst ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      children: [
        Text(name, style: const TextStyle(fontFamily: 'Outfit', fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
        Text(caption, style: const TextStyle(fontFamily: 'Outfit', fontSize: 12, color: Color(0xFF64748B))),
      ],
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: iconFirst ? [icon, const SizedBox(width: 6), text] : [text, const SizedBox(width: 6), icon],
    );
  }
}

class _Chip extends StatelessWidget {
  final String asset;
  final String fallback;

  const _Chip(this.asset, this.fallback);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      width: 34,
      height: 34,
      errorBuilder: (_, _, _) => Container(
        width: 34,
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFF8FAFC), border: Border.all(color: const Color(0xFFE2E8F0))),
        child: Text(fallback, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}

class _FocusCard extends StatelessWidget {
  const _FocusCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFEBF5F6), Color(0xFFDEEFF1)]),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD4E8EB), width: 1.2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: const Stack(
          alignment: Alignment.centerLeft,
          children: [
            Positioned(right: 0, top: 0, bottom: 0, width: 130, child: CustomPaint(painter: _StonesPainter())),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: 'Focus of the day: ', style: TextStyle(fontFamily: 'Outfit', fontSize: 15, color: Color(0xFF64748B))),
                    TextSpan(text: 'Career', style: TextStyle(fontFamily: 'Outfit', fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF135A66))),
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
  const _HoroscopeCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDF5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF3EED8), width: 1.2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Positioned(
              right: -12,
              bottom: -12,
              width: 150,
              height: 120,
              child: Image.asset('assets/images/horoscope_chart_watermark.png', fit: BoxFit.contain, errorBuilder: (_, _, _) => const SizedBox()),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 18, 48, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Your today's horoscope", style: TextStyle(fontFamily: 'Outfit', fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                  SizedBox(height: 10),
                  Text(
                    'Give yourself time to heal and focus on your well-being today. Avoid unhealthy habits and choose nourishing foods. Stay patient—positive career opportunities are on the way, while love brings warmth and connection.',
                    style: TextStyle(fontFamily: 'Outfit', fontSize: 13, height: 1.55, color: Color(0xFF374151)),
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
  const _DirectionRow();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _SymbolColumn(title: 'Favourable Direction', image: 'assets/images/compass_direction.png', value: 'North')),
          SizedBox(width: 8),
          Expanded(child: _SymbolColumn(title: 'Lucky Colour', image: 'assets/images/lucky_clover.png', value: 'Pink')),
        ],
      ),
    );
  }
}

class _SymbolColumn extends StatelessWidget {
  final String title;
  final String image;
  final String value;

  const _SymbolColumn({required this.title, required this.image, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'Outfit', fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
        const SizedBox(height: 12),
        Image.asset(image, width: 96, height: 96, fit: BoxFit.contain),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 22, height: 1.2, color: const Color(0x66197A88)),
            const SizedBox(width: 5),
            Container(width: 3.5, height: 3.5, decoration: const BoxDecoration(color: Color(0xFF197A88), shape: BoxShape.circle)),
            const SizedBox(width: 7),
            Text(value, style: const TextStyle(fontFamily: 'Outfit', fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF197A88))),
            const SizedBox(width: 7),
            Container(width: 3.5, height: 3.5, decoration: const BoxDecoration(color: Color(0xFF197A88), shape: BoxShape.circle)),
            const SizedBox(width: 5),
            Container(width: 22, height: 1.2, color: const Color(0x66197A88)),
          ],
        ),
      ],
    );
  }
}

class _FunFactsCard extends StatelessWidget {
  const _FunFactsCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/images/fun_facts_bg.png', fit: BoxFit.fill)),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 18, 20, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Fun Facts', style: TextStyle(fontFamily: 'Outfit', fontSize: 17, fontWeight: FontWeight.w700, color: Colors.white)),
                SizedBox(height: 8),
                Text(
                  "Leo is ruled by the Sun, which is why it's traditionally associated with confidence, creativity, warmth, and a natural desire to shine.",
                  style: TextStyle(fontFamily: 'Outfit', fontSize: 13, height: 1.5, color: Color(0xFFF1F5F9)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LuckyCard extends StatelessWidget {
  const _LuckyCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Image.asset(
        'assets/images/numerology_lucky_number.png',
        width: double.infinity,
        fit: BoxFit.fitWidth,
      ),
    );
  }
}

class _DestinyCard extends StatelessWidget {
  const _DestinyCard();

  @override
  Widget build(BuildContext context) {
    return Image.asset('assets/images/destiny_number_card.png', width: double.infinity, fit: BoxFit.fitWidth);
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
              ? const [Color(0xFF1E6C75), Color(0x221E6C75), Colors.transparent]
              : const [Colors.transparent, Color(0x221E6C75), Color(0xFF1E6C75)],
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) {
    return Container(width: 3.5, height: 3.5, decoration: const BoxDecoration(color: Color(0xFF1E6C75), shape: BoxShape.circle));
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
    canvas.drawPath(path, Paint()..color = const Color(0xFF1E6C75));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RingsPainter extends CustomPainter {
  final double cx;
  final double cy;

  const _RingsPainter({required this.cx, required this.cy});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(cx, cy);
    canvas.drawCircle(center, 132, Paint()..color = const Color(0x8CE7DFBF)..style = PaintingStyle.stroke);
    canvas.drawCircle(
      center,
      104,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0x8CD4ECEA), Color(0x40EDF7F6), Color(0x00000000)],
          stops: [0, 0.7, 1],
        ).createShader(Rect.fromCircle(center: center, radius: 104)),
    );
    canvas.drawCircle(center, 102, Paint()..color = const Color(0x47268C96)..style = PaintingStyle.stroke);
  }

  @override
  bool shouldRepaint(covariant _RingsPainter oldDelegate) => false;
}

class _StonesPainter extends CustomPainter {
  const _StonesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(Offset(size.width * 0.68, size.height * 0.4), 28, Paint()..color = const Color(0x99CDE4EA)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8));
    final hill = Path()
      ..moveTo(0, size.height)
      ..quadraticBezierTo(size.width * 0.45, size.height * 0.58, size.width, size.height * 0.72)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(hill, Paint()..color = const Color(0xFF7FAFB7));
    final cx = size.width * 0.68;
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, size.height * 0.72), width: 44, height: 20), Paint()..color = const Color(0xFF237A87));
    final mid = Rect.fromCenter(center: Offset(cx, size.height * 0.52), width: 35, height: 16);
    canvas.drawOval(mid, Paint()..color = const Color(0xFFE2F0F2));
    canvas.drawOval(mid, Paint()..color = const Color(0xFF237A87)..style = PaintingStyle.stroke..strokeWidth = 1.3);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, size.height * 0.36), width: 25, height: 13), Paint()..color = const Color(0xFFB9DFE6));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PageGlowPainter extends CustomPainter {
  const _PageGlowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);
    final top = Rect.fromLTWH(0, 0, size.width, size.height * 0.45);
    canvas.drawRect(
      top,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0.95, -0.9),
          radius: 0.9,
          colors: [Color(0xD9FBF4DC), Color(0x66FFFDF5), Color(0x00FFFFFF)],
          stops: [0, 0.5, 1],
        ).createShader(top),
    );
    canvas.drawRect(
      top,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.95, -0.85),
          radius: 0.85,
          colors: [Color(0xD9D9EAE9), Color(0x59EDF6F5), Color(0x00FFFFFF)],
          stops: [0, 0.45, 1],
        ).createShader(top),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
