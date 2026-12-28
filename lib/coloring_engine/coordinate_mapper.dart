import 'dart:math' as math;
import 'dart:ui';

import 'package:vector_math/vector_math_64.dart';

class ArtworkFit {
  const ArtworkFit({
    required this.scale,
    required this.offset,
    required this.fittedRect,
  });

  final double scale;
  final Offset offset;
  final Rect fittedRect;

  static ArtworkFit compute(Size canvasSize, Rect viewBox) {
    if (canvasSize.width <= 0 ||
        canvasSize.height <= 0 ||
        viewBox.width <= 0 ||
        viewBox.height <= 0) {
      return const ArtworkFit(
        scale: 1.0,
        offset: Offset.zero,
        fittedRect: Rect.zero,
      );
    }

    final scaleX = canvasSize.width / viewBox.width;
    final scaleY = canvasSize.height / viewBox.height;
    final scale = math.min(scaleX, scaleY);

    final fittedW = viewBox.width * scale;
    final fittedH = viewBox.height * scale;
    final offsetX = (canvasSize.width - fittedW) / 2.0;
    final offsetY = (canvasSize.height - fittedH) / 2.0;

    return ArtworkFit(
      scale: scale,
      offset: Offset(offsetX, offsetY),
      fittedRect: Rect.fromLTWH(offsetX, offsetY, fittedW, fittedH),
    );
  }
}

class CoordinateMapper {
  /// Maps a point in screen/widget local coordinates through the inverse
  /// viewport transform and letterboxed fit back into SVG viewBox coordinates.
  static Offset? screenToViewBox({
    required Offset screenPoint,
    required Matrix4 viewportMatrix,
    required Size canvasSize,
    required Rect viewBox,
  }) {
    final fit = ArtworkFit.compute(canvasSize, viewBox);
    if (fit.scale <= 0) return null;

    final inverse = Matrix4.identity();
    final det = inverse.copyInverse(viewportMatrix);
    if (det == 0.0) return null;

    final transformed = inverse.transform3(
      Vector3(screenPoint.dx, screenPoint.dy, 0),
    );

    final vx = (transformed.x - fit.offset.dx) / fit.scale + viewBox.left;
    final vy = (transformed.y - fit.offset.dy) / fit.scale + viewBox.top;
    return Offset(vx, vy);
  }

  /// Maps a point in SVG viewBox coordinates forward to screen coordinates.
  static Offset viewBoxToScreen({
    required Offset viewBoxPoint,
    required Matrix4 viewportMatrix,
    required Size canvasSize,
    required Rect viewBox,
  }) {
    final fit = ArtworkFit.compute(canvasSize, viewBox);
    final canvasX =
        (viewBoxPoint.dx - viewBox.left) * fit.scale + fit.offset.dx;
    final canvasY = (viewBoxPoint.dy - viewBox.top) * fit.scale + fit.offset.dy;
    final transformed = viewportMatrix.transform3(Vector3(canvasX, canvasY, 0));
    return Offset(transformed.x, transformed.y);
  }
}
