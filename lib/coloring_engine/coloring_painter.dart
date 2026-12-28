import 'package:flutter/rendering.dart';

import 'coordinate_mapper.dart';
import 'drawing_document.dart';
import 'svg_artwork.dart';

class RegionHitTester {
  /// Returns the topmost fillable region ID containing [viewBoxPoint], or null.
  static String? hitTest(ColoringPageArtwork artwork, Offset viewBoxPoint) {
    if (!artwork.viewBox.contains(viewBoxPoint)) {
      return null;
    }
    for (var i = artwork.fills.length - 1; i >= 0; i--) {
      final region = artwork.fills[i];
      if (region.bounds.contains(viewBoxPoint) &&
          region.path.contains(viewBoxPoint)) {
        return region.id;
      }
    }
    return null;
  }
}

class ColoringPainter extends CustomPainter {
  ColoringPainter({
    required this.artwork,
    required this.document,
    this.activeStroke,
    this.blankOutlineOnly = false,
    this.repaintVersion = 0,
  });

  final ColoringPageArtwork artwork;
  final DrawingDocument? document;
  final BrushStroke? activeStroke;
  final bool blankOutlineOnly;
  final int repaintVersion;

  @override
  void paint(Canvas canvas, Size size) {
    final fit = ArtworkFit.compute(size, artwork.viewBox);
    if (fit.scale <= 0) return;

    canvas.save();
    canvas.translate(fit.offset.dx, fit.offset.dy);
    canvas.scale(fit.scale, fit.scale);
    canvas.translate(-artwork.viewBox.left, -artwork.viewBox.top);

    // Clip to artwork viewBox so brush strokes never spill outside page bounds.
    canvas.clipRect(artwork.viewBox);

    // 1. Paper background
    final bgPaint = Paint()..color = const Color(0xFFFFFFFF);
    canvas.drawRect(artwork.viewBox, bgPaint);

    // 2. Fill regions (unless rendering blank outline for print)
    if (!blankOutlineOnly && document != null) {
      for (final region in artwork.fills) {
        final colorVal = document!.regionColors[region.id];
        if (colorVal == null) continue;
        final color = Color(colorVal);
        final fillPaint = Paint()
          ..color = color
          ..style = PaintingStyle.fill
          ..isAntiAlias = true;
        canvas.drawPath(region.path, fillPaint);

        // Micro-bleed stroke prevents anti-aliased hairline gaps at shared edges
        // without corrupting outlines (outlines are drawn on top in step 4).
        final seamPaint = Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.75
          ..strokeJoin = StrokeJoin.round
          ..isAntiAlias = true;
        canvas.drawPath(region.path, seamPaint);
      }

      // 3. Brush & eraser strokes in an isolated layer so eraser clears only strokes
      final allStrokes = [...document!.strokes, ?activeStroke];
      if (allStrokes.isNotEmpty) {
        canvas.saveLayer(artwork.viewBox, Paint());
        for (final stroke in allStrokes) {
          _drawStroke(canvas, stroke);
        }
        canvas.restore();
      }
    }

    // 4. Crisp outline layer rendered above all fills and brush strokes
    for (final outline in artwork.outlines) {
      final outlinePaint = Paint()
        ..color = outline.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = outline.strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true;
      canvas.drawPath(outline.path, outlinePaint);
    }

    canvas.restore();
  }

  void _drawStroke(Canvas canvas, BrushStroke stroke) {
    if (stroke.points.isEmpty) return;
    final paint = Paint()
      ..color = stroke.isEraser
          ? const Color(0x00000000)
          : Color(stroke.colorValue)
      ..blendMode = stroke.isEraser ? BlendMode.clear : BlendMode.srcOver
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke.strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    if (stroke.points.length == 1) {
      final dotPaint = Paint()
        ..color = paint.color
        ..blendMode = paint.blendMode
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;
      canvas.drawCircle(stroke.points.first, stroke.strokeWidth / 2, dotPaint);
      return;
    }

    final path = Path()..moveTo(stroke.points.first.dx, stroke.points.first.dy);
    for (var i = 1; i < stroke.points.length - 1; i++) {
      final p0 = stroke.points[i];
      final p1 = stroke.points[i + 1];
      final mid = Offset((p0.dx + p1.dx) / 2, (p0.dy + p1.dy) / 2);
      path.quadraticBezierTo(p0.dx, p0.dy, mid.dx, mid.dy);
    }
    path.lineTo(stroke.points.last.dx, stroke.points.last.dy);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ColoringPainter oldDelegate) {
    return oldDelegate.artwork != artwork ||
        oldDelegate.document != document ||
        oldDelegate.activeStroke != activeStroke ||
        oldDelegate.blankOutlineOnly != blankOutlineOnly ||
        oldDelegate.repaintVersion != repaintVersion;
  }
}
