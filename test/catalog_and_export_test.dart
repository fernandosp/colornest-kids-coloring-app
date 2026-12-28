import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kids_coloring_app/coloring_engine/drawing_document.dart';
import 'package:kids_coloring_app/coloring_engine/svg_artwork.dart';
import 'package:kids_coloring_app/features/creations/creations_repository.dart';
import 'package:kids_coloring_app/features/export/pdf_export_service.dart';
import 'package:kids_coloring_app/features/library/starter_catalog.dart';
import 'package:pdf/pdf.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('StarterCatalog SVG validation', () {
    test('contains 30 original valid SVG pages across 6 themes', () {
      expect(StarterCatalog.themes.length, 6);
      expect(StarterCatalog.pages.length, 30);

      final seenPageIds = <String>{};
      for (final page in StarterCatalog.pages) {
        expect(
          seenPageIds.add(page.id),
          isTrue,
          reason: 'Duplicate ${page.id}',
        );
        final art = SvgArtworkParser.parse(
          page.svgData,
          pageId: page.id,
          version: page.version,
        );
        expect(art.fills, isNotEmpty, reason: '${page.id} missing fills');
        expect(art.outlines, isNotEmpty, reason: '${page.id} missing outlines');
      }
    });
  });

  group('LocalCreationsRepository', () {
    test('saves, lists, loads, and deletes drawings atomically', () async {
      final tmpDir = await Directory.systemTemp.createTemp('colornest_test_');
      try {
        final repo = LocalCreationsRepository(overrideDirectory: tmpDir);
        final doc = DrawingDocument(
          id: 'c1',
          pageId: 'animal_cat',
          artworkVersion: 1,
          title: 'Friendly Cat',
          updatedAt: DateTime(2026, 12, 28, 10, 0),
          regionColors: {'head': 0xFFFFCA3A},
        );
        await repo.saveCreation(doc);

        final list = await repo.listCreations();
        expect(list.length, 1);
        expect(list.first.regionColors['head'], 0xFFFFCA3A);

        final loaded = await repo.loadCreation('c1');
        expect(loaded, isNotNull);
        expect(loaded!.title, 'Friendly Cat');

        await repo.deleteCreation('c1');
        expect(await repo.listCreations(), isEmpty);
      } finally {
        if (await tmpDir.exists()) {
          await tmpDir.delete(recursive: true);
        }
      }
    });
  });

  group('PdfExportService', () {
    test('resolves A4 and US Letter page formats accurately', () {
      final page = StarterCatalog.pages.first;
      final art = SvgArtworkParser.parse(page.svgData, pageId: page.id);

      final a4 = PdfExportService.resolvePageFormat(
        const ExportOptions(paperSize: PaperSizeOption.a4),
        art,
      );
      expect(a4.width, closeTo(PdfPageFormat.a4.width, 0.1));
      expect(a4.height, closeTo(PdfPageFormat.a4.height, 0.1));

      final letter = PdfExportService.resolvePageFormat(
        const ExportOptions(paperSize: PaperSizeOption.usLetter),
        art,
      );
      expect(letter.width, closeTo(PdfPageFormat.letter.width, 0.1));
      expect(letter.height, closeTo(PdfPageFormat.letter.height, 0.1));
    });

    test('generates valid PDF bytes for colored and blank pages', () async {
      final page = StarterCatalog.pages.first;
      final art = SvgArtworkParser.parse(page.svgData, pageId: page.id);
      final doc = DrawingDocument(
        id: 'pdf_test',
        pageId: page.id,
        artworkVersion: 1,
        title: page.title,
        updatedAt: DateTime(2026, 12, 28),
        regionColors: {'head': 0xFFFF595E},
        strokes: [
          const BrushStroke(
            id: 's1',
            points: [Offset(100, 100), Offset(200, 200)],
            colorValue: 0xFF1982C4,
            strokeWidth: 16,
          ),
        ],
      );

      final coloredPdf = await PdfExportService.buildPdf(
        artwork: art,
        document: doc,
        options: const ExportOptions(
          paperSize: PaperSizeOption.a4,
          blankOutlineOnly: false,
          title: 'Friendly Cat',
        ),
      );
      expect(coloredPdf.length, greaterThan(500));
      expect(String.fromCharCodes(coloredPdf.take(5)), '%PDF-');

      final blankPdf = await PdfExportService.buildPdf(
        artwork: art,
        options: const ExportOptions(
          paperSize: PaperSizeOption.usLetter,
          blankOutlineOnly: true,
          title: 'Friendly Cat',
        ),
      );
      expect(blankPdf.length, greaterThan(500));
      expect(String.fromCharCodes(blankPdf.take(5)), '%PDF-');
    });
  });
}
