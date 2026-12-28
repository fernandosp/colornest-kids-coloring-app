import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../../app/app_theme.dart';
import '../../coloring_engine/coloring_painter.dart';
import '../../coloring_engine/drawing_document.dart';
import '../../coloring_engine/svg_artwork.dart';
import '../creations/creations_repository.dart';
import '../export/pdf_export_service.dart';
import '../library/coloring_theme.dart';
import '../library/starter_catalog.dart';

class ParentGateDialog extends StatefulWidget {
  const ParentGateDialog({super.key});

  @override
  State<ParentGateDialog> createState() => _ParentGateDialogState();
}

class _ParentGateDialogState extends State<ParentGateDialog> {
  late final int _a;
  late final int _b;
  final TextEditingController _controller = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    final rng = Random();
    _a = 12 + rng.nextInt(9);
    _b = 4 + rng.nextInt(6);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _verify() {
    final parsed = int.tryParse(_controller.text.trim());
    if (parsed == _a + _b) {
      Navigator.of(context).pop(true);
    } else {
      setState(() => _error = 'Please enter the correct sum.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Parent Check'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Ask a grown-up to solve this to open the Parent Area:'),
          const SizedBox(height: 12),
          Text(
            'What is $_a + $_b?',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            autofocus: true,
            decoration: InputDecoration(
              labelText: 'Answer',
              errorText: _error,
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (_) => _verify(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _verify, child: const Text('Continue')),
      ],
    );
  }
}

class ParentHubScreen extends StatefulWidget {
  const ParentHubScreen({super.key, required this.repository});

  final CreationsRepository repository;

  @override
  State<ParentHubScreen> createState() => _ParentHubScreenState();
}

class _ParentHubScreenState extends State<ParentHubScreen> {
  PaperSizeOption _paperSize = PaperSizeOption.a4;
  PaperOrientationOption _orientation = PaperOrientationOption.auto;
  bool _blankOutlineOnly = false;
  bool _busy = false;

  List<DrawingDocument> _creations = const [];
  DrawingDocument? _selectedCreation;
  ColoringPageMeta _selectedStarterPage = StarterCatalog.pages.first;

  @override
  void initState() {
    super.initState();
    _loadCreations();
  }

  Future<void> _loadCreations() async {
    final list = await widget.repository.listCreations();
    if (!mounted) return;
    setState(() {
      _creations = list;
      if (list.isNotEmpty) {
        _selectedCreation = list.first;
      }
    });
  }

  ColoringPageMeta get _activePage {
    if (!_blankOutlineOnly && _selectedCreation != null) {
      return StarterCatalog.findById(_selectedCreation!.pageId) ??
          _selectedStarterPage;
    }
    return _selectedStarterPage;
  }

  Future<void> _printPdf() async {
    setState(() => _busy = true);
    try {
      final page = _activePage;
      final artwork = SvgArtworkParser.parse(
        page.svgData,
        pageId: page.id,
        version: page.version,
      );
      final options = ExportOptions(
        paperSize: _paperSize,
        orientation: _orientation,
        blankOutlineOnly: _blankOutlineOnly || _selectedCreation == null,
        title: page.title,
      );
      final bytes = await PdfExportService.buildPdf(
        artwork: artwork,
        document: _blankOutlineOnly ? null : _selectedCreation,
        options: options,
      );
      await Printing.layoutPdf(
        onLayout: (_) async => bytes,
        name: '${page.id}.pdf',
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sharePdf() async {
    setState(() => _busy = true);
    try {
      final page = _activePage;
      final artwork = SvgArtworkParser.parse(
        page.svgData,
        pageId: page.id,
        version: page.version,
      );
      final options = ExportOptions(
        paperSize: _paperSize,
        orientation: _orientation,
        blankOutlineOnly: _blankOutlineOnly || _selectedCreation == null,
        title: page.title,
      );
      final bytes = await PdfExportService.buildPdf(
        artwork: artwork,
        document: _blankOutlineOnly ? null : _selectedCreation,
        options: options,
      );
      await Printing.sharePdf(bytes: bytes, filename: '${page.id}.pdf');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final page = _activePage;
    final artwork = SvgArtworkParser.parse(
      page.svgData,
      pageId: page.id,
      version: page.version,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Parent Area & Print Studio',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '1. What to Print or Export',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(
                        value: false,
                        icon: Icon(Icons.color_lens_rounded),
                        label: Text('Colored Artwork'),
                      ),
                      ButtonSegment(
                        value: true,
                        icon: Icon(Icons.edit_note_rounded),
                        label: Text('Blank Coloring Page'),
                      ),
                    ],
                    selected: {_blankOutlineOnly},
                    onSelectionChanged: (v) =>
                        setState(() => _blankOutlineOnly = v.first),
                  ),
                  const SizedBox(height: 14),
                  if (!_blankOutlineOnly) ...[
                    if (_creations.isEmpty)
                      const Text(
                        'No saved colored artwork yet. Switching to Blank Coloring Page or color a page first.',
                        style: TextStyle(color: AppTheme.inkMuted),
                      )
                    else
                      DropdownButtonFormField<DrawingDocument>(
                        initialValue: _selectedCreation,
                        decoration: const InputDecoration(
                          labelText: 'Saved Artwork',
                          border: OutlineInputBorder(),
                        ),
                        items: _creations
                            .map(
                              (c) => DropdownMenuItem(
                                value: c,
                                child: Text(c.title),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => _selectedCreation = v),
                      ),
                  ] else
                    DropdownButtonFormField<ColoringPageMeta>(
                      initialValue: _selectedStarterPage,
                      decoration: const InputDecoration(
                        labelText: 'Starter Page',
                        border: OutlineInputBorder(),
                      ),
                      items: StarterCatalog.pages
                          .map(
                            (p) => DropdownMenuItem(
                              value: p,
                              child: Text(p.title),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _selectedStarterPage = v);
                      },
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '2. Paper & Layout',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  SegmentedButton<PaperSizeOption>(
                    segments: const [
                      ButtonSegment(
                        value: PaperSizeOption.a4,
                        label: Text('A4 (210×297 mm)'),
                      ),
                      ButtonSegment(
                        value: PaperSizeOption.usLetter,
                        label: Text('US Letter (8.5×11 in)'),
                      ),
                    ],
                    selected: {_paperSize},
                    onSelectionChanged: (v) =>
                        setState(() => _paperSize = v.first),
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<PaperOrientationOption>(
                    segments: const [
                      ButtonSegment(
                        value: PaperOrientationOption.auto,
                        label: Text('Auto'),
                      ),
                      ButtonSegment(
                        value: PaperOrientationOption.portrait,
                        label: Text('Portrait'),
                      ),
                      ButtonSegment(
                        value: PaperOrientationOption.landscape,
                        label: Text('Landscape'),
                      ),
                    ],
                    selected: {_orientation},
                    onSelectionChanged: (v) =>
                        setState(() => _orientation = v.first),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: Container(
                      height: 220,
                      width: 220,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: CustomPaint(
                        painter: ColoringPainter(
                          artwork: artwork,
                          document: _blankOutlineOnly
                              ? null
                              : _selectedCreation,
                          blankOutlineOnly:
                              _blankOutlineOnly || _selectedCreation == null,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _busy ? null : _printPdf,
                          icon: const Icon(Icons.print_rounded),
                          label: const Text('Print PDF'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _busy ? null : _sharePdf,
                          icon: const Icon(Icons.ios_share_rounded),
                          label: const Text('Export / Share PDF'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Privacy & Offline Guarantee',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'ColorNest works 100% offline. No child personal data, analytics, or ads are collected. All drawings stay on this device unless you choose to print or export.',
                    style: TextStyle(color: AppTheme.inkMuted),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
