import 'package:flutter/material.dart';

// Fond décoratif des cartes. Les coordonnées sont dessinées sur une grille
// de 360 x 140 puis adaptées aux dimensions de chaque carte.
class CitySkyline extends CustomPainter {
  const CitySkyline(this.id);
  final String id;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 360, size.height / 140);
    const area = Rect.fromLTWH(0, 0, 360, 140);
    final colors = switch (id) {
      'sf' => const [Color(0xFF557DA0), Color(0xFFF5C898), Color(0xFF4D7188)],
      'nyc' => const [Color(0xFF284362), Color(0xFF91A2BC), Color(0xFF334960)],
      _ => const [Color(0xFF496789), Color(0xFFBEA9AD), Color(0xFF38516E)],
    };
    final sky = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: colors,
      stops: const [0, 0.67, 1],
    );
    canvas.drawRect(area, Paint()..shader = sky.createShader(area));

    void line(
      double x,
      double y,
      double endX,
      double endY,
      Color color,
      double width,
    ) {
      canvas.drawLine(
        Offset(x, y),
        Offset(endX, endY),
        Paint()
          ..color = color
          ..strokeWidth = width,
      );
    }

    // Relief au loin et reflet du ciel dans l'eau.
    final hills = Path()
      ..moveTo(0, 110)
      ..lineTo(0, 73)
      ..quadraticBezierTo(55, 55, 130, 96)
      ..quadraticBezierTo(195, 78, 240, 88)
      ..quadraticBezierTo(340, 58, 360, 77)
      ..lineTo(360, 110)
      ..close();
    canvas.drawPath(hills, Paint()..color = const Color(0x60415B77));
    const ink = Color(0xFF234059);
    const lit = Color(0xCCFFDAA2);
    const haze = Color(0x55648199);

    if (id == 'sf') {
      // Pont suspendu de San Francisco.
      const bridge = Color(0xFF934F47);
      canvas.drawCircle(
        const Offset(213, 73),
        12,
        Paint()..color = const Color(0xFFFFDCAE),
      );
      for (final x in [122.0, 237.0]) {
        final y = x == 122 ? 68.0 : 30.0;
        for (final dx in [0.0, 8.0]) {
          line(x + dx, y, x + dx, 110, bridge, 3);
        }
        for (double j = y + 6; j < 106; j += 13) {
          line(x, j, x + 8, j, bridge, 2.6);
        }
      }
      final cable = Path()
        ..moveTo(0, 87)
        ..quadraticBezierTo(75, 103, 126, 70)
        ..quadraticBezierTo(193, 120, 241, 34)
        ..quadraticBezierTo(297, 105, 360, 75);
      canvas.drawPath(
        cable,
        Paint()
          ..color = bridge
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
      for (final segment in cable.computeMetrics()) {
        for (double d = 0; d < segment.length; d += 6) {
          final p = segment.getTangentForOffset(d)!.position;
          line(p.dx, p.dy, p.dx, 97 - p.dx / 42, bridge, 0.65);
        }
      }
      line(0, 97, 360, 88, bridge, 4);
      line(0, 100, 360, 91, ink, 1);
    } else {
      // Silhouettes de Manhattan ou du quartier de Westminster.
      for (int i = 0; i < 35; i++) {
        final x = i * 11.0;
        final y = 100.0 - (i * 17 % 29) * (id == 'nyc' ? 1.55 : 0.6);
        line(x, y, x, 110, i.isEven ? ink : const Color(0xFF3F566F), 11);
        for (double j = y + 5; j < 104; j += 7) {
          line(x - 3, j, x - 1, j, lit, 1);
          line(x + 2, j, x + 3, j, haze, 2);
        }
      }
      if (id == 'nyc') {
        line(234, 50, 234, 110, ink, 22);
        line(234, 40, 234, 56, ink, 14);
        line(234, 32, 234, 44, ink, 7);
        line(234, 17, 234, 37, lit, 1.3);
        for (double j = 55; j < 100; j += 5) {
          line(226, j, 242, j, lit, 0.7);
        }
        for (int i = 0; i < 120; i++) {
          final x = (i * 47 % 360).toDouble(), y = (i * 29 % 115).toDouble();
          line(x, y, x - 2, y + 5, Colors.white24, 0.6);
        }
      } else {
        line(250, 48, 250, 110, ink, 19);
        final roof = Path()
          ..moveTo(238, 49)
          ..lineTo(250, 25)
          ..lineTo(262, 49)
          ..close();
        canvas.drawPath(roof, Paint()..color = ink);
        canvas.drawCircle(const Offset(250, 60), 7, Paint()..color = lit);
        line(250, 60, 250, 55, ink, 1.3);
        line(250, 60, 254, 61, ink, 1.3);
        for (double x = 244; x <= 256; x += 4) {
          line(x, 72, x, 101, lit, 0.8);
        }
        line(0, 103, 360, 103, ink, 5);
      }
    }
    for (int i = 0; i < 82; i++) {
      final x = (i * 53 % 360).toDouble(), y = 111.0 + i * 7 % 29;
      line(x, y, x + 4 + i % 12, y, Colors.white24, 0.7);
    }

    // Ombre pour maintenir le contraste du texte avec le ciel.
    const shade = LinearGradient(
      colors: [
        Color(0xEF0B243B),
        Color(0xA517354E),
        Color(0x080D2038),
        Color(0x7710223B),
      ],
      stops: [0, 0.40, 0.69, 1],
    );
    canvas.drawRect(area, Paint()..shader = shade.createShader(area));
    const lower = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0x55142B42), Colors.transparent, Color(0xCC0D2237)],
      stops: [0, 0.46, 1],
    );
    canvas.drawRect(area, Paint()..shader = lower.createShader(area));
    canvas.restore();
  }

  @override
  bool shouldRepaint(CitySkyline oldDelegate) => oldDelegate.id != id;
}
