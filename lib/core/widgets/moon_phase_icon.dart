import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/moonbow_theme.dart';

/// Ikon fase bulan: 0 = bulan baru, 2 = kuartal awal, 4 = purnama,
/// 6 = kuartal akhir. Fase 5–7 adalah cermin dari fase 3–1.
class MoonPhaseIcon extends StatelessWidget {
  const MoonPhaseIcon({
    super.key,
    required this.phase,
    this.size = 24,
    this.lit,
    this.shade,
  });

  final int phase;
  final double size;
  final Color? lit;
  final Color? shade;

  @override
  Widget build(BuildContext context) {
    final p = MoonbowPalette.of(context);
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _MoonPhasePainter(phase % 8, lit ?? moonbowGold, shade ?? p.beigeDark),
      ),
    );
  }
}

class _MoonPhasePainter extends CustomPainter {
  _MoonPhasePainter(this.phase, this.lit, this.shade);

  final int phase;
  final Color lit;
  final Color shade;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    canvas.drawCircle(c, r, Paint()..color = shade);

    // Sisi terang: setengah lingkaran di kanan (menuju purnama) dikurangi atau
    // ditambah setengah elips terminator. Fase menyusut dicerminkan.
    final waning = phase > 4;
    final a = (waning ? 8 - phase : phase) * math.pi / 4;
    final rx = math.max(r * math.cos(a).abs(), 0.01);

    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..arcTo(Rect.fromCircle(center: c, radius: r), -math.pi / 2, math.pi, false)
      ..arcTo(
        Rect.fromCenter(center: c, width: rx * 2, height: r * 2),
        math.pi / 2,
        math.cos(a) >= 0 ? -math.pi : math.pi,
        false,
      )
      ..close();

    canvas.save();
    if (waning) {
      canvas.translate(c.dx, 0);
      canvas.scale(-1, 1);
      canvas.translate(-c.dx, 0);
    }
    canvas.drawPath(path, Paint()..color = lit);
    canvas.restore();

    canvas.drawCircle(
      c,
      r - size.shortestSide * 0.02,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.shortestSide * 0.04
        ..color = lit.withAlpha(140),
    );
  }

  @override
  bool shouldRepaint(_MoonPhasePainter old) =>
      old.phase != phase || old.lit != lit || old.shade != shade;
}
