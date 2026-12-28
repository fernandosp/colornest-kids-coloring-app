import 'dart:ui';

import 'package:path_parsing/path_parsing.dart';
import 'package:xml/xml.dart';

class SvgValidationException implements Exception {
  SvgValidationException(this.message);
  final String message;

  @override
  String toString() => 'SvgValidationException: $message';
}

class FillRegion {
  const FillRegion({
    required this.id,
    required this.path,
    required this.bounds,
  });

  final String id;
  final Path path;
  final Rect bounds;
}

class OutlineStroke {
  const OutlineStroke({
    required this.id,
    required this.path,
    required this.strokeWidth,
    required this.color,
  });

  final String id;
  final Path path;
  final double strokeWidth;
  final Color color;
}

class ColoringPageArtwork {
  const ColoringPageArtwork({
    required this.id,
    required this.version,
    required this.viewBox,
    required this.fills,
    required this.outlines,
  });

  final String id;
  final int version;
  final Rect viewBox;
  final List<FillRegion> fills;
  final List<OutlineStroke> outlines;

  double get aspectRatio =>
      viewBox.height == 0 ? 1.0 : viewBox.width / viewBox.height;
}

class _FlutterPathProxy extends PathProxy {
  _FlutterPathProxy(this.path);
  final Path path;

  @override
  void close() => path.close();

  @override
  void cubicTo(
    double x1,
    double y1,
    double x2,
    double y2,
    double x3,
    double y3,
  ) => path.cubicTo(x1, y1, x2, y2, x3, y3);

  @override
  void lineTo(double x, double y) => path.lineTo(x, y);

  @override
  void moveTo(double x, double y) => path.moveTo(x, y);
}

class SvgArtworkParser {
  static const _forbiddenTags = {'script', 'image', 'foreignobject', 'iframe'};

  static ColoringPageArtwork parse(
    String svgContent, {
    required String pageId,
    int version = 1,
  }) {
    final XmlDocument doc;
    try {
      doc = XmlDocument.parse(svgContent);
    } on XmlException catch (e) {
      throw SvgValidationException('Malformed SVG XML: ${e.message}');
    }

    final svgRoot = doc.rootElement;
    if (svgRoot.name.local.toLowerCase() != 'svg') {
      throw SvgValidationException('Root element must be <svg>.');
    }

    _validateSecurity(svgRoot);

    final viewBox = _parseViewBox(svgRoot);
    final fills = <FillRegion>[];
    final outlines = <OutlineStroke>[];
    final seenFillIds = <String>{};

    for (final element in svgRoot.childElements) {
      final tag = element.name.local.toLowerCase();
      if (tag == 'g') {
        final groupId = element.getAttribute('id') ?? '';
        if (groupId == 'fills') {
          _collectFills(element, fills, seenFillIds);
        } else if (groupId == 'outlines') {
          _collectOutlines(element, outlines);
        }
      }
    }

    if (fills.isEmpty) {
      throw SvgValidationException(
        'SVG "$pageId" must contain at least one fillable region in <g id="fills">.',
      );
    }
    if (outlines.isEmpty) {
      throw SvgValidationException(
        'SVG "$pageId" must contain at least one outline in <g id="outlines">.',
      );
    }

    return ColoringPageArtwork(
      id: pageId,
      version: version,
      viewBox: viewBox,
      fills: List.unmodifiable(fills),
      outlines: List.unmodifiable(outlines),
    );
  }

  static void _validateSecurity(XmlElement root) {
    for (final node in root.descendants.whereType<XmlElement>()) {
      final tag = node.name.local.toLowerCase();
      if (_forbiddenTags.contains(tag)) {
        throw SvgValidationException('Forbidden SVG element <$tag>.');
      }
      for (final attr in node.attributes) {
        final name = attr.name.local.toLowerCase();
        if (name.startsWith('on')) {
          throw SvgValidationException('Forbidden event attribute "$name".');
        }
        if ((name == 'href' || name == 'xlink:href') &&
            attr.value.trim().isNotEmpty) {
          throw SvgValidationException(
            'External/href references are forbidden.',
          );
        }
      }
    }
  }

  static Rect _parseViewBox(XmlElement svgRoot) {
    final raw = svgRoot.getAttribute('viewBox');
    if (raw == null || raw.trim().isEmpty) {
      throw SvgValidationException('Missing required viewBox attribute.');
    }
    final parts = raw
        .trim()
        .split(RegExp(r'[\s,]+'))
        .map(double.tryParse)
        .toList();
    if (parts.length != 4 || parts.any((v) => v == null)) {
      throw SvgValidationException('Invalid viewBox "$raw".');
    }
    final w = parts[2]!;
    final h = parts[3]!;
    if (w <= 0 || h <= 0) {
      throw SvgValidationException('viewBox width and height must be > 0.');
    }
    return Rect.fromLTWH(parts[0]!, parts[1]!, w, h);
  }

  static void _collectFills(
    XmlElement group,
    List<FillRegion> fills,
    Set<String> seenIds,
  ) {
    for (final child in group.childElements) {
      if (child.name.local.toLowerCase() == 'g') {
        _collectFills(child, fills, seenIds);
        continue;
      }
      final id = child.getAttribute('id')?.trim() ?? '';
      if (id.isEmpty) {
        throw SvgValidationException(
          'Every fill region must have a non-empty id.',
        );
      }
      if (!seenIds.add(id)) {
        throw SvgValidationException('Duplicate fill region id "$id".');
      }
      final path = _elementToPath(child, requireClosed: true);
      final fillRule = child.getAttribute('fill-rule')?.toLowerCase();
      if (fillRule == 'evenodd') {
        path.fillType = PathFillType.evenOdd;
      }
      fills.add(FillRegion(id: id, path: path, bounds: path.getBounds()));
    }
  }

  static void _collectOutlines(XmlElement group, List<OutlineStroke> outlines) {
    var index = 0;
    for (final child in group.childElements) {
      if (child.name.local.toLowerCase() == 'g') {
        _collectOutlines(child, outlines);
        continue;
      }
      final id = child.getAttribute('id')?.trim() ?? 'outline_${index++}';
      final path = _elementToPath(child, requireClosed: false);
      final strokeWidth =
          double.tryParse(child.getAttribute('stroke-width') ?? '') ?? 4.0;
      final strokeAttr = child.getAttribute('stroke') ?? '#1E293B';
      outlines.add(
        OutlineStroke(
          id: id,
          path: path,
          strokeWidth: strokeWidth,
          color: _parseColor(strokeAttr),
        ),
      );
    }
  }

  static Path _elementToPath(XmlElement el, {required bool requireClosed}) {
    final tag = el.name.local.toLowerCase();
    final path = Path();
    switch (tag) {
      case 'path':
        final d = el.getAttribute('d')?.trim() ?? '';
        if (d.isEmpty) {
          throw SvgValidationException('<path> is missing "d" attribute.');
        }
        if (requireClosed && !RegExp(r'[zZ]').hasMatch(d)) {
          throw SvgValidationException(
            'Fill <path id="${el.getAttribute('id')}"> must be closed with Z.',
          );
        }
        writeSvgPathDataToPath(d, _FlutterPathProxy(path));
        return path;
      case 'circle':
        final cx = double.parse(el.getAttribute('cx') ?? '0');
        final cy = double.parse(el.getAttribute('cy') ?? '0');
        final r = double.parse(el.getAttribute('r') ?? '0');
        if (r <= 0) {
          throw SvgValidationException('<circle> radius must be > 0.');
        }
        path.addOval(Rect.fromCircle(center: Offset(cx, cy), radius: r));
        return path;
      case 'ellipse':
        final cx = double.parse(el.getAttribute('cx') ?? '0');
        final cy = double.parse(el.getAttribute('cy') ?? '0');
        final rx = double.parse(el.getAttribute('rx') ?? '0');
        final ry = double.parse(el.getAttribute('ry') ?? '0');
        if (rx <= 0 || ry <= 0) {
          throw SvgValidationException('<ellipse> radii must be > 0.');
        }
        path.addOval(
          Rect.fromCenter(
            center: Offset(cx, cy),
            width: rx * 2,
            height: ry * 2,
          ),
        );
        return path;
      case 'rect':
        final x = double.parse(el.getAttribute('x') ?? '0');
        final y = double.parse(el.getAttribute('y') ?? '0');
        final w = double.parse(el.getAttribute('width') ?? '0');
        final h = double.parse(el.getAttribute('height') ?? '0');
        final rx = double.tryParse(el.getAttribute('rx') ?? '0') ?? 0;
        if (w <= 0 || h <= 0) {
          throw SvgValidationException('<rect> width/height must be > 0.');
        }
        final rect = Rect.fromLTWH(x, y, w, h);
        if (rx > 0) {
          path.addRRect(RRect.fromRectAndRadius(rect, Radius.circular(rx)));
        } else {
          path.addRect(rect);
        }
        return path;
      case 'polygon':
        final pts = _parsePoints(el.getAttribute('points') ?? '');
        if (pts.length < 3) {
          throw SvgValidationException('<polygon> needs at least 3 points.');
        }
        path.addPolygon(pts, true);
        return path;
      case 'polyline':
        if (requireClosed) {
          throw SvgValidationException(
            '<polyline> cannot be a closed fill region.',
          );
        }
        final pts = _parsePoints(el.getAttribute('points') ?? '');
        if (pts.length < 2) {
          throw SvgValidationException('<polyline> needs at least 2 points.');
        }
        path.addPolygon(pts, false);
        return path;
      case 'line':
        if (requireClosed) {
          throw SvgValidationException(
            '<line> cannot be a closed fill region.',
          );
        }
        final x1 = double.parse(el.getAttribute('x1') ?? '0');
        final y1 = double.parse(el.getAttribute('y1') ?? '0');
        final x2 = double.parse(el.getAttribute('x2') ?? '0');
        final y2 = double.parse(el.getAttribute('y2') ?? '0');
        path.moveTo(x1, y1);
        path.lineTo(x2, y2);
        return path;
      default:
        throw SvgValidationException('Unsupported SVG shape <$tag>.');
    }
  }

  static List<Offset> _parsePoints(String raw) {
    final nums = raw
        .trim()
        .split(RegExp(r'[\s,]+'))
        .where((s) => s.isNotEmpty)
        .map(double.parse)
        .toList();
    final pts = <Offset>[];
    for (var i = 0; i + 1 < nums.length; i += 2) {
      pts.add(Offset(nums[i], nums[i + 1]));
    }
    return pts;
  }

  static Color _parseColor(String raw) {
    final s = raw.trim();
    if (s.startsWith('#') && s.length == 7) {
      final val = int.tryParse(s.substring(1), radix: 16);
      if (val != null) return Color(0xFF000000 | val);
    }
    return const Color(0xFF1E293B);
  }
}
