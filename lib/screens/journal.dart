import 'package:flutter/material.dart';
import 'package:ui_assessment/screens/bottomNavigation.dart';

class JournalPage extends StatefulWidget {
  const JournalPage({super.key});

  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  static const _months = ['Sep', 'Oct', 'Nov'];
  String _month = 'Oct';

  final List<_Entry> _entries = [
    const _Entry('12', 'Aug', 'Mon', '06:30 PM', 'A Day To Remember', 'Today felt like a good day to slow down. I finally made time for something I had....'),
    const _Entry('10', 'Aug', 'Mon', '06:30 PM', 'A Thought To Keep', "I'm learning to trust my own pace and enjoy the journey...."),
    const _Entry('9', 'Aug', 'Mon', '06:30 PM', 'Something I Realized', 'Small steps can still move me closer to where I want to be....'),
  ];

  Future<void> _addEntry() async {
    final title = TextEditingController();
    final body = TextEditingController();
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(24, 16, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('New Entry', style: TextStyle(fontFamily: 'Outfit', fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
              const SizedBox(height: 14),
              TextField(controller: title, style: _fieldStyle, decoration: const InputDecoration(hintText: 'Title', hintStyle: _hintStyle)),
              const SizedBox(height: 10),
              TextField(controller: body, minLines: 3, maxLines: 5, style: _fieldStyle, decoration: const InputDecoration(hintText: 'Write what you felt today', hintStyle: _hintStyle)),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF14474D)),
                  onPressed: () => Navigator.pop(context, title.text.trim().isNotEmpty),
                  child: const Text('Save'),
                ),
              ),
            ],
          ),
        );
      },
    );
    if (saved == true && mounted) {
      setState(() {
        _entries.insert(0, _Entry('6', 'Dec', 'Sun', '09:41 AM', title.text.trim(), body.text.trim().isEmpty ? 'A new note.' : body.text.trim()));
      });
    }
    title.dispose();
    body.dispose();
  }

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
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(24, 8, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your Journal', style: TextStyle(fontFamily: 'Outfit', fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFF111827), letterSpacing: -0.3)),
                      SizedBox(height: 3),
                      Text('A Space To Be You', style: TextStyle(fontFamily: 'Outfit', fontSize: 14, color: Color(0xFF64748B))),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 28),
                  child: _JournalBook(),
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final month in _months) ...[
                      _MonthChip(
                        label: month,
                        selected: month == _month,
                        onTap: () => setState(() => _month = month),
                      ),
                      if (month != _months.last) const SizedBox(width: 10),
                    ],
                  ],
                ),
                const SizedBox(height: 18),
                const _StarDivider(),
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text('Recent Entries', style: TextStyle(fontFamily: 'Outfit', fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                      ),
                      GestureDetector(
                        onTap: _addEntry,
                        child: const Text('+ Add Entry', style: TextStyle(fontFamily: 'Outfit', fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1B7584))),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [for (final entry in _entries) _EntryCard(entry: entry)],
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

const _fieldStyle = TextStyle(fontFamily: 'Outfit', fontSize: 15, color: Color(0xFF111827));
const _hintStyle = TextStyle(fontFamily: 'Outfit', fontSize: 14, color: Color(0xFF94A3B8));

class _Entry {
  final String day;
  final String month;
  final String weekday;
  final String time;
  final String title;
  final String body;

  const _Entry(this.day, this.month, this.weekday, this.time, this.title, this.body);
}

class _JournalBook extends StatelessWidget {
  const _JournalBook();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth * 0.92).clamp(260.0, 340.0);
        final height = width * (418 / 363);
        return Center(
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 26, offset: const Offset(3, 10)),
              ],
            ),
            child: Image.asset(
              'assets/images/journalbook.png',
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(color: const Color(0xFF13454E), borderRadius: BorderRadius.circular(22)),
                child: const Text("SANIYA'S JOURNAL", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MonthChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _MonthChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF14474D) : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: selected ? const Color(0xFF14474D) : const Color(0xFFE2E8F0), width: 1.2),
          boxShadow: selected
              ? [BoxShadow(color: const Color(0xFF14474D).withValues(alpha: 0.25), blurRadius: 10, offset: const Offset(0, 3))]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Outfit',
            fontSize: 14,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            color: selected ? Colors.white : const Color(0xFF1E293B),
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
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFFFFFFF), Color(0xFFF1F8F8)]),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2EEF0), width: 1.2),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            child: Column(
              children: [
                Text(entry.day, style: const TextStyle(fontFamily: 'Outfit', fontSize: 24, fontWeight: FontWeight.w600, color: Color(0xFF268C96), height: 1)),
                const SizedBox(height: 2),
                Text(entry.month, style: const TextStyle(fontFamily: 'Outfit', fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827), height: 1.1)),
                Text(entry.weekday, style: const TextStyle(fontFamily: 'Outfit', fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFF64748B))),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(width: 1, height: 52, color: const Color(0xFFE2E8F0)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontFamily: 'Outfit', fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                const SizedBox(height: 3),
                Text(entry.body, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontFamily: 'Outfit', fontSize: 12, color: Color(0xFF64748B), height: 1.35)),
                const SizedBox(height: 6),
                Text(entry.time, style: const TextStyle(fontFamily: 'Outfit', fontSize: 11, color: Color(0xFF94A3B8))),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFF334155), size: 20),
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
    final paint = Paint()..color = const Color(0xFF1E6C75);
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

class _PageGlowPainter extends CustomPainter {
  const _PageGlowPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);
    final top = Rect.fromLTWH(0, 0, size.width, size.height * 0.5);
    canvas.drawRect(
      top,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0.95, -0.9),
          radius: 0.9,
          colors: [Color(0xE6FBF4DC), Color(0x66FFFDF5), Color(0x00FFFFFF)],
          stops: [0, 0.5, 1],
        ).createShader(top),
    );
    canvas.drawRect(
      top,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.9, -0.85),
          radius: 0.85,
          colors: [Color(0xD9D9EAE9), Color(0x59EDF6F5), Color(0x00FFFFFF)],
          stops: [0, 0.45, 1],
        ).createShader(top),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
