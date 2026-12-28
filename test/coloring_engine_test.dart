import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_coloring_app/coloring_engine/coloring_painter.dart';
import 'package:kids_coloring_app/coloring_engine/coordinate_mapper.dart';
import 'package:kids_coloring_app/coloring_engine/drawing_document.dart';
import 'package:kids_coloring_app/coloring_engine/history_stack.dart';
import 'package:kids_coloring_app/coloring_engine/svg_artwork.dart';

const _sampleSvg = '''
<svg viewBox="0 0 400 400" xmlns="http://www.w3.org/2000/svg">
  <g id="fills">
    <rect id="bg" x="20" y="20" width="360" height="360" />
    <circle id="sun" cx="100" cy="100" r="40" />
    <path id="ring" fill-rule="evenodd" d="M 200 150 A 50 50 0 1 0 200 250 A 50 50 0 1 0 200 150 Z M 200 180 A 20 20 0 1 1 200 220 A 20 20 0 1 1 200 180 Z" />
  </g>
  <g id="outlines">
    <rect x="20" y="20" width="360" height="360" stroke="#1E293B" stroke-width="6" />
    <circle cx="100" cy="100" r="40" stroke="#1E293B" stroke-width="6" />
  </g>
</svg>
''';

void main() {
  group('SvgArtworkParser', () {
    test('parses valid SVG with fills and outlines', () {
      final art = SvgArtworkParser.parse(_sampleSvg, pageId: 'test_1');
      expect(art.viewBox, const Rect.fromLTWH(0, 0, 400, 400));
      expect(art.fills.length, 3);
      expect(art.outlines.length, 2);
    });

    test('rejects forbidden <script> tag', () {
      const bad =
          '<svg viewBox="0 0 100 100"><script>alert(1)</script><g id="fills"><rect id="a" x="0" y="0" width="10" height="10"/></g><g id="outlines"><rect x="0" y="0" width="10" height="10"/></g></svg>';
      expect(
        () => SvgArtworkParser.parse(bad, pageId: 'bad'),
        throwsA(isA<SvgValidationException>()),
      );
    });

    test('rejects duplicate fill region IDs', () {
      const dup =
          '<svg viewBox="0 0 100 100"><g id="fills"><rect id="a" x="0" y="0" width="10" height="10"/><circle id="a" cx="50" cy="50" r="10"/></g><g id="outlines"><rect x="0" y="0" width="10" height="10"/></g></svg>';
      expect(
        () => SvgArtworkParser.parse(dup, pageId: 'dup'),
        throwsA(isA<SvgValidationException>()),
      );
    });

    test('rejects open fill path without Z', () {
      const open =
          '<svg viewBox="0 0 100 100"><g id="fills"><path id="a" d="M 10 10 L 50 50 L 10 50"/></g><g id="outlines"><rect x="0" y="0" width="10" height="10"/></g></svg>';
      expect(
        () => SvgArtworkParser.parse(open, pageId: 'open'),
        throwsA(isA<SvgValidationException>()),
      );
    });
  });

  group('CoordinateMapper & HitTester', () {
    test(
      'round-trips screen <-> viewBox under zoom, pan, and letterboxing',
      () {
        const viewBox = Rect.fromLTWH(0, 0, 400, 400);
        const canvasSize = Size(800, 400); // letterboxed horizontally
        final viewport = Matrix4.identity()
          ..translateByDouble(120.0, -40.0, 0.0, 1.0)
          ..scaleByDouble(2.0, 2.0, 1.0, 1.0);

        const original = Offset(100, 100);
        final screen = CoordinateMapper.viewBoxToScreen(
          viewBoxPoint: original,
          viewportMatrix: viewport,
          canvasSize: canvasSize,
          viewBox: viewBox,
        );
        final recovered = CoordinateMapper.screenToViewBox(
          screenPoint: screen,
          viewportMatrix: viewport,
          canvasSize: canvasSize,
          viewBox: viewBox,
        );

        expect(recovered, isNotNull);
        expect(recovered!.dx, closeTo(original.dx, 0.001));
        expect(recovered.dy, closeTo(original.dy, 0.001));
      },
    );

    test('hit-tests topmost overlapping region and respects holes', () {
      final art = SvgArtworkParser.parse(_sampleSvg, pageId: 'hit');
      // Inside sun (which overlaps bg) -> should hit sun
      expect(RegionHitTester.hitTest(art, const Offset(100, 100)), 'sun');
      // Inside bg outside sun -> should hit bg
      expect(RegionHitTester.hitTest(art, const Offset(350, 350)), 'bg');
      // Inside ring hole (center 200,200) -> falls through ring to bg!
      expect(RegionHitTester.hitTest(art, const Offset(200, 200)), 'bg');
      // Outside viewBox -> null
      expect(RegionHitTester.hitTest(art, const Offset(-5, 50)), isNull);
    });
  });

  group('HistoryStack & DrawingDocument', () {
    test('executes, undoes, redoes, and serializes cleanly', () {
      final doc = DrawingDocument(
        id: 'doc_1',
        pageId: 'test_1',
        artworkVersion: 1,
        title: 'Sun',
        updatedAt: DateTime(2026, 12, 28),
      );
      final history = HistoryStack(maxEntries: 50);

      history.execute(
        FillRegionCommand(
          regionId: 'sun',
          previousColor: null,
          newColor: 0xFFFFD166,
        ),
        doc,
      );
      expect(doc.regionColors['sun'], 0xFFFFD166);
      expect(history.canUndo, isTrue);

      history.execute(
        AddStrokeCommand(
          const BrushStroke(
            id: 's1',
            points: [Offset(10, 10), Offset(20, 20)],
            colorValue: 0xFFFF6B5B,
            strokeWidth: 8,
          ),
        ),
        doc,
      );
      expect(doc.strokes.length, 1);

      expect(history.undo(doc), isTrue);
      expect(doc.strokes, isEmpty);
      expect(history.canRedo, isTrue);

      expect(history.redo(doc), isTrue);
      expect(doc.strokes.length, 1);

      final roundTrip = DrawingDocument.fromJson(doc.toJson());
      expect(roundTrip.regionColors['sun'], 0xFFFFD166);
      expect(roundTrip.strokes.length, 1);
    });
  });
}
