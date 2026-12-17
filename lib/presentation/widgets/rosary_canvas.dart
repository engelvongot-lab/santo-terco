import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../domain/rosary_models.dart';

class RosaryCanvas extends StatelessWidget {
  final List<RosaryNode> nodes;
  final int? activeBeadIndex;
  final Set<int> completedBeads;
  final int? suggestedNextIndex;
  final ValueChanged<int> onBeadTap;

  const RosaryCanvas({
    super.key,
    required this.nodes,
    required this.activeBeadIndex,
    required this.completedBeads,
    required this.suggestedNextIndex,
    required this.onBeadTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        final geometry = _RosaryGeometry.compute(size);

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (details) {
            final tappedIndex = geometry.hitTest(details.localPosition);
            if (tappedIndex != null) {
              HapticFeedback.selectionClick();
              onBeadTap(tappedIndex);
            }
          },
          child: CustomPaint(
            size: size,
            painter: _RosaryPainter(
              nodes: nodes,
              geometry: geometry,
              activeBeadIndex: activeBeadIndex,
              completedBeads: completedBeads,
              suggestedNextIndex: suggestedNextIndex,
              colorScheme: Theme.of(context).colorScheme,
            ),
          ),
        );
      },
    );
  }
}

class _RosaryGeometry {
  static const double logicalWidth = 252;
  static const double logicalHeight = 512;

  final double scale;
  final Offset origin;
  final Path loopPath;
  final List<Offset> positions; // posições em pixels reais para os 61 nós

  _RosaryGeometry({
    required this.scale,
    required this.origin,
    required this.loopPath,
    required this.positions,
  });

  Offset toScreen(double lx, double ly) =>
      Offset(origin.dx + lx * scale, origin.dy + ly * scale);

  static _RosaryGeometry compute(Size size) {
    final safeW = math.max(size.width, 1.0);
    final safeH = math.max(size.height, 1.0);
    final scale = math.min(safeW / logicalWidth, safeH / logicalHeight) * 0.94;
    final origin = Offset(
      (safeW - logicalWidth * scale) / 2,
      (safeH - logicalHeight * scale) / 2,
    );

    Offset map(double lx, double ly) =>
        Offset(origin.dx + lx * scale, origin.dy + ly * scale);

    final positions = List<Offset>.filled(61, Offset.zero);

    // Haste vertical alinhada ao entremeio (x = 135)
    positions[0] = map(135, 474); // Crucifixo
    positions[1] = map(135, 438); // 1ª conta grande (Pai-Nosso inicial)
    positions[2] = map(135, 420); // 1ª Ave-Maria inicial
    positions[3] = map(135, 406); // 2ª Ave-Maria inicial
    positions[4] = map(135, 392); // 3ª Ave-Maria inicial
    positions[5] = map(
      135,
      374,
    ); // 1º Mistério (conta grande antes do entremeio)
    positions[60] = map(135, 348); // Entremeio (Medalha)

    // Coroa no formato de coração assimétrico (curvas de Bézier cúbicas)
    final p0 = map(135, 348); // Base no entremeio
    final p1 = map(225, 198); // Curva externa direita
    final p2 = map(157, 106); // Reentrância superior direita do coração
    final p3 = map(98, 21); // Pico alto do arco esquerdo
    final p4 = map(27, 149); // Curva externa esquerda

    final c1a = map(182, 310);
    final c1b = map(230, 258);

    final c2a = map(222, 136);
    final c2b = map(194, 110);

    final c3a = map(150, 62);
    final c3b = map(128, 21);

    final c4a = map(58, 21);
    final c4b = map(27, 82);

    final c5a = map(27, 232);
    final c5b = map(74, 308);

    final loopPath = Path()
      ..moveTo(p0.dx, p0.dy)
      ..cubicTo(c1a.dx, c1a.dy, c1b.dx, c1b.dy, p1.dx, p1.dy)
      ..cubicTo(c2a.dx, c2a.dy, c2b.dx, c2b.dy, p2.dx, p2.dy)
      ..cubicTo(c3a.dx, c3a.dy, c3b.dx, c3b.dy, p3.dx, p3.dy)
      ..cubicTo(c4a.dx, c4a.dy, c4b.dx, c4b.dy, p4.dx, p4.dy)
      ..cubicTo(c5a.dx, c5a.dy, c5b.dx, c5b.dy, p0.dx, p0.dy);

    // Distribuição exata das 54 contas (índices 6 a 59) pelo comprimento real da curva
    final metric = loopPath.computeMetrics().first;
    final totalLen = metric.length;

    const Set<int> loopBigBeads = {16, 27, 38, 49};
    final List<double> weights = [];
    double totalWeight = 0;

    totalWeight += 2.3;
    weights.add(totalWeight);

    for (int idx = 7; idx <= 59; idx++) {
      final isBig = loopBigBeads.contains(idx);
      final prevWasBig = loopBigBeads.contains(idx - 1);
      final step = (isBig || prevWasBig) ? 1.9 : 1.0;
      totalWeight += step;
      weights.add(totalWeight);
    }

    totalWeight += 2.3;

    for (int i = 0; i < 54; i++) {
      final distance = ((weights[i] / totalWeight) * totalLen).clamp(
        0.0,
        totalLen,
      );
      final tangent = metric.getTangentForOffset(distance);
      positions[6 + i] = tangent?.position ?? p0;
    }

    return _RosaryGeometry(
      scale: scale,
      origin: origin,
      loopPath: loopPath,
      positions: positions,
    );
  }

  int? hitTest(Offset tap) {
    int? bestIndex;
    double bestDistance = double.infinity;
    final maxRadius = math.max(24.0, 18.0 * scale);

    for (int i = 0; i < positions.length; i++) {
      final dist = (tap - positions[i]).distance;
      final threshold = (i == 0 || i == 60) ? maxRadius * 1.35 : maxRadius;
      if (dist <= threshold && dist < bestDistance) {
        bestDistance = dist;
        bestIndex = i;
      }
    }
    return bestIndex;
  }
}

class _RosaryPainter extends CustomPainter {
  final List<RosaryNode> nodes;
  final _RosaryGeometry geometry;
  final int? activeBeadIndex;
  final Set<int> completedBeads;
  final int? suggestedNextIndex;
  final ColorScheme colorScheme;

  _RosaryPainter({
    required this.nodes,
    required this.geometry,
    required this.activeBeadIndex,
    required this.completedBeads,
    required this.suggestedNextIndex,
    required this.colorScheme,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final s = geometry.scale;
    final pos = geometry.positions;

    // 1. Corrente / cordão seguindo o contorno em coração
    final chainPaint = Paint()
      ..color = colorScheme.outline.withValues(alpha: 0.55)
      ..strokeWidth = math.max(1.4, 2.0 * s)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(geometry.loopPath, chainPaint);
    canvas.drawLine(pos[60], pos[0], chainPaint);

    // 2. Silhueta de Nossa Senhora na parte interna do terço
    _drawMarySilhouette(canvas, s);

    // 3. Desenhar cada nó (contas, entremeio e crucifixo)
    for (final node in nodes) {
      final center = pos[node.index];
      final isActive = activeBeadIndex == node.index;
      final isCompleted = completedBeads.contains(node.index);
      final isSuggested =
          suggestedNextIndex == node.index && activeBeadIndex == null;

      if (node.type == BeadType.crucifix) {
        _drawCrucifix(canvas, center, s, isActive, isCompleted, isSuggested);
      } else if (node.type == BeadType.centerpiece) {
        _drawCenterpiece(canvas, center, s, isActive, isCompleted, isSuggested);
      } else {
        final isBig =
            node.type == BeadType.ourFatherIntro ||
            node.type == BeadType.mysteryOurFather;
        _drawBead(
          canvas,
          center,
          s,
          isBig: isBig,
          isActive: isActive,
          isCompleted: isCompleted,
          isSuggested: isSuggested,
        );
      }
    }
  }

  void _drawMarySilhouette(Canvas canvas, double s) {
    Offset pt(double x, double y) => geometry.toScreen(x, y);

    final mainStroke = Paint()
      ..color = const Color(0xFF8C5A2B).withValues(alpha: 0.78)
      ..strokeWidth = math.max(1.8, 3.0 * s)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final detailStroke = Paint()
      ..color = const Color(0xFF8C5A2B).withValues(alpha: 0.78)
      ..strokeWidth = math.max(1.3, 2.1 * s)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // 1. Auréola oval inclinada
    final haloCenter = pt(144, 168);
    canvas.save();
    canvas.translate(haloCenter.dx, haloCenter.dy);
    canvas.rotate(0.50);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: 104 * s, height: 26 * s),
      mainStroke,
    );
    canvas.restore();

    // 2. Manto / véu (partindo debaixo da auréola, contornando a testa e descendo até a haste)
    final pHaloJoin = pt(116, 166);
    final pVeilFold = pt(88, 200);
    final pVeilMid = pt(144, 246);
    final pStemJoin = pt(155, 286);

    final veilPath = Path()
      ..moveTo(pHaloJoin.dx, pHaloJoin.dy)
      ..cubicTo(
        pt(100, 174).dx,
        pt(100, 174).dy,
        pt(86, 188).dx,
        pt(86, 188).dy,
        pVeilFold.dx,
        pVeilFold.dy,
      )
      ..cubicTo(
        pt(108, 204).dx,
        pt(108, 204).dy,
        pt(130, 218).dx,
        pt(130, 218).dy,
        pVeilMid.dx,
        pVeilMid.dy,
      )
      ..cubicTo(
        pt(150, 259).dx,
        pt(150, 259).dy,
        pt(154, 272).dx,
        pt(154, 272).dy,
        pStemJoin.dx,
        pStemJoin.dy,
      );
    canvas.drawPath(veilPath, mainStroke);

    // 3. Perfil sereno do rosto (testa, nariz, lábios e queixo)
    final pBrow = pt(102, 231);
    final pNose = pt(109, 252);
    final pUpperLip = pt(119, 257);
    final pLowerLip = pt(124, 264);
    final pChin = pt(143, 274);
    final pJawEnd = pt(152, 272);

    final facePath = Path()
      ..moveTo(pVeilFold.dx, pVeilFold.dy)
      ..cubicTo(
        pt(89, 213).dx,
        pt(89, 213).dy,
        pt(94, 223).dx,
        pt(94, 223).dy,
        pBrow.dx,
        pBrow.dy,
      )
      ..cubicTo(
        pt(104, 238).dx,
        pt(104, 238).dy,
        pt(107, 245).dx,
        pt(107, 245).dy,
        pNose.dx,
        pNose.dy,
      )
      ..cubicTo(
        pt(113, 254).dx,
        pt(113, 254).dy,
        pt(117, 255).dx,
        pt(117, 255).dy,
        pUpperLip.dx,
        pUpperLip.dy,
      )
      ..cubicTo(
        pt(118, 260).dx,
        pt(118, 260).dy,
        pt(121, 262).dx,
        pt(121, 262).dy,
        pLowerLip.dx,
        pLowerLip.dy,
      )
      ..cubicTo(
        pt(127, 270).dx,
        pt(127, 270).dy,
        pt(134, 274).dx,
        pt(134, 274).dy,
        pChin.dx,
        pChin.dy,
      )
      ..cubicTo(
        pt(148, 274).dx,
        pt(148, 274).dy,
        pt(151, 273).dx,
        pt(151, 273).dy,
        pJawEnd.dx,
        pJawEnd.dy,
      );
    canvas.drawPath(facePath, detailStroke);

    // 4. Sobrancelha e olho fechado em oração
    final eyebrowPath = Path()
      ..moveTo(pt(102, 229).dx, pt(102, 229).dy)
      ..quadraticBezierTo(
        pt(111, 226).dx,
        pt(111, 226).dy,
        pt(120, 230).dx,
        pt(120, 230).dy,
      );
    canvas.drawPath(eyebrowPath, detailStroke);

    final eyelidPath = Path()
      ..moveTo(pt(110, 236).dx, pt(110, 236).dy)
      ..quadraticBezierTo(
        pt(116, 241).dx,
        pt(116, 241).dy,
        pt(124, 237).dx,
        pt(124, 237).dy,
      );
    canvas.drawPath(eyelidPath, detailStroke);

    // 5. Linha fluida ligando o entremeio ao manto/ombro
    final pBase = pt(135, 338);
    final pCloakTip = pt(173, 265);

    final stemPath = Path()
      ..moveTo(pBase.dx, pBase.dy)
      ..cubicTo(
        pt(135, 316).dx,
        pt(135, 316).dy,
        pt(144, 300).dx,
        pt(144, 300).dy,
        pStemJoin.dx,
        pStemJoin.dy,
      )
      ..cubicTo(
        pt(162, 278).dx,
        pt(162, 278).dy,
        pt(168, 272).dx,
        pt(168, 272).dy,
        pCloakTip.dx,
        pCloakTip.dy,
      );
    canvas.drawPath(stemPath, mainStroke);
  }

  void _drawBead(
    Canvas canvas,
    Offset center,
    double s, {
    required bool isBig,
    required bool isActive,
    required bool isCompleted,
    required bool isSuggested,
  }) {
    final baseRadius = (isBig ? 7.2 : 4.7) * s;
    final radius = isActive ? baseRadius * 1.35 : baseRadius;

    if (isActive || isSuggested) {
      final haloPaint = Paint()
        ..color = (isActive ? colorScheme.primary : colorScheme.tertiary)
            .withValues(alpha: isActive ? 0.30 : 0.25)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, radius + 5.5 * s, haloPaint);

      final ringPaint = Paint()
        ..color = isActive ? colorScheme.primary : colorScheme.tertiary
        ..strokeWidth = math.max(1.5, 2.0 * s)
        ..style = PaintingStyle.stroke;
      canvas.drawCircle(center, radius + 3.0 * s, ringPaint);
    }

    Color fillColor;
    if (isActive) {
      fillColor = colorScheme.primary;
    } else if (isCompleted) {
      fillColor = const Color(0xFF2E7D32);
    } else if (isBig) {
      fillColor = const Color(0xFF8C5A2B);
    } else {
      fillColor = const Color(0xFFD7C2A3);
    }

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.28)
        ..strokeWidth = math.max(0.8, 1.0 * s)
        ..style = PaintingStyle.stroke,
    );

    canvas.drawCircle(
      center + Offset(-radius * 0.3, -radius * 0.3),
      radius * 0.28,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.45)
        ..style = PaintingStyle.fill,
    );
  }

  void _drawCenterpiece(
    Canvas canvas,
    Offset center,
    double s,
    bool isActive,
    bool isCompleted,
    bool isSuggested,
  ) {
    final w = 18.0 * s;
    final h = 22.0 * s;
    final rect = Rect.fromCenter(center: center, width: w, height: h);

    if (isActive || isSuggested) {
      canvas.drawOval(
        rect.inflate(5.5 * s),
        Paint()
          ..color = (isActive ? colorScheme.primary : colorScheme.tertiary)
              .withValues(alpha: 0.28),
      );
    }

    Color fillColor;
    if (isActive) {
      fillColor = colorScheme.primary;
    } else if (isCompleted) {
      fillColor = const Color(0xFF2E7D32);
    } else {
      fillColor = const Color(0xFFB58938);
    }

    canvas.drawOval(rect, Paint()..color = fillColor);
    canvas.drawOval(
      rect,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.2, 1.4 * s),
    );
    canvas.drawOval(
      rect.deflate(3.5 * s),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(0.8, 1.0 * s),
    );
  }

  void _drawCrucifix(
    Canvas canvas,
    Offset center,
    double s,
    bool isActive,
    bool isCompleted,
    bool isSuggested,
  ) {
    if (isActive || isSuggested) {
      canvas.drawCircle(
        center,
        25 * s,
        Paint()
          ..color = (isActive ? colorScheme.primary : colorScheme.tertiary)
              .withValues(alpha: 0.26),
      );
    }

    Color crossColor;
    if (isActive) {
      crossColor = colorScheme.primary;
    } else if (isCompleted) {
      crossColor = const Color(0xFF2E7D32);
    } else {
      crossColor = const Color(0xFF6D4C2F);
    }

    final barThickness = 6.5 * s;
    final verticalRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: center + Offset(0, 2 * s),
        width: barThickness,
        height: 44 * s,
      ),
      Radius.circular(2.5 * s),
    );
    final horizontalRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: center + Offset(0, -8 * s),
        width: 30 * s,
        height: barThickness,
      ),
      Radius.circular(2.5 * s),
    );

    final fillPaint = Paint()..color = crossColor;
    canvas.drawRRect(verticalRect, fillPaint);
    canvas.drawRRect(horizontalRect, fillPaint);

    final strokePaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.32)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(0.9, 1.0 * s);
    canvas.drawRRect(verticalRect, strokePaint);
    canvas.drawRRect(horizontalRect, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _RosaryPainter oldDelegate) {
    return oldDelegate.activeBeadIndex != activeBeadIndex ||
        oldDelegate.suggestedNextIndex != suggestedNextIndex ||
        oldDelegate.completedBeads.length != completedBeads.length ||
        oldDelegate.colorScheme != colorScheme ||
        oldDelegate.geometry.scale != geometry.scale;
  }
}
