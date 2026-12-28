import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../coloring_engine/coloring_painter.dart';
import '../../coloring_engine/drawing_document.dart';
import '../../coloring_engine/svg_artwork.dart';

enum PaperSizeOption { a4, usLetter }

enum PaperOrientationOption { auto, portrait, landscape }

class ExportOptions {
  const ExportOptions({
    this.paperSize = PaperSizeOption.a4,
    this.orientation = PaperOrientationOption.auto,
    this.blankOutlineOnly = false,
    this.title = 'ColorNest',
  });

  final PaperSizeOption paperSize;
  final PaperOrientationOption orientation;
  final bool blankOutlineOnly;
  final String title;
}

class PdfExportService {
  static PdfPageFormat resolvePageFormat(
    ExportOptions options,
    ColoringPageArtwork artwork,
  ) {
    final base = options.paperSize == PaperSizeOption.a4
        ? PdfPageFormat.a4
        : PdfPageFormat.letter;

    final useLandscape = switch (options.orientation) {
      PaperOrientationOption.landscape => true,
      PaperOrientationOption.portrait => false,
      PaperOrientationOption.auto => artwork.aspectRatio > 1.05,
    };

    return useLandscape ? base.landscape : base.portrait;
  }

  /// Renders the artwork (colored or blank) to a high-resolution PNG (~300 DPI).
  static Future<Uint8List> renderArtworkPng({
    required ColoringPageArtwork artwork,
    DrawingDocument? document,
    bool blankOutlineOnly = false,
    int maxDimensionPx = 2400,
  }) async {
    final aspect = artwork.aspectRatio;
    final width = aspect >= 1.0
        ? maxDimensionPx.toDouble()
        : (maxDimensionPx * aspect).roundToDouble();
    final height = aspect >= 1.0
        ? (maxDimensionPx / aspect).roundToDouble()
        : maxDimensionPx.toDouble();

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, Rect.fromLTWH(0, 0, width, height));
    final painter = ColoringPainter(
      artwork: artwork,
      document: document,
      blankOutlineOnly: blankOutlineOnly,
    );
    painter.paint(canvas, Size(width, height));

    final picture = recorder.endRecording();
    final image = await picture.toImage(width.toInt(), height.toInt());
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    picture.dispose();

    if (byteData == null) {
      throw StateError('Failed to encode artwork PNG.');
    }
    return byteData.buffer.asUint8List();
  }

  /// Builds a print-ready PDF document with safe margins, centered artwork,
  /// and zero clipping on A4 or US Letter.
  static Future<Uint8List> buildPdf({
    required ColoringPageArtwork artwork,
    DrawingDocument? document,
    ExportOptions options = const ExportOptions(),
  }) async {
    final format = resolvePageFormat(options, artwork);
    final pngBytes = await renderArtworkPng(
      artwork: artwork,
      document: document,
      blankOutlineOnly: options.blankOutlineOnly,
    );

    final pdf = pw.Document(title: options.title, author: 'ColorNest');
    final pdfImage = pw.MemoryImage(pngBytes);
    const marginPts = 14.0 * PdfPageFormat.mm;

    pdf.addPage(
      pw.Page(
        pageFormat: format,
        margin: const pw.EdgeInsets.all(marginPts),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              pw.Expanded(
                child: pw.Center(
                  child: pw.Image(pdfImage, fit: pw.BoxFit.contain),
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    options.title,
                    style: const pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.grey700,
                    ),
                  ),
                  pw.Text(
                    options.blankOutlineOnly ? 'Coloring Page' : 'My Artwork',
                    style: const pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.grey600,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}
