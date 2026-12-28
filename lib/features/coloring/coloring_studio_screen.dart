import 'package:material_ui/material_ui.dart';

import '../../app/app_theme.dart';
import '../../coloring_engine/coloring_painter.dart';
import '../../coloring_engine/coordinate_mapper.dart';
import '../../coloring_engine/drawing_document.dart';
import '../../coloring_engine/history_stack.dart';
import '../../coloring_engine/svg_artwork.dart';
import '../creations/creations_repository.dart';
import '../library/coloring_theme.dart';

enum ColoringTool { fill, brush, eraser, pan }

class ColoringStudioScreen extends StatefulWidget {
  const ColoringStudioScreen({
    super.key,
    required this.page,
    required this.repository,
    this.existingDocument,
  });

  final ColoringPageMeta page;
  final CreationsRepository repository;
  final DrawingDocument? existingDocument;

  @override
  State<ColoringStudioScreen> createState() => _ColoringStudioScreenState();
}

class _ColoringStudioScreenState extends State<ColoringStudioScreen> {
  late final ColoringPageArtwork _artwork;
  late final DrawingDocument _document;
  final HistoryStack _history = HistoryStack(maxEntries: 100);
  final TransformationController _transformController =
      TransformationController();

  ColoringTool _activeTool = ColoringTool.fill;
  Color _selectedColor = AppTheme.kidPalette.first;
  double _brushWidth = 18.0;
  int _repaintVersion = 0;

  BrushStroke? _activeStroke;
  final Set<int> _activePointers = <int>{};
  Size _canvasSize = Size.zero;

  @override
  void initState() {
    super.initState();
    _artwork = SvgArtworkParser.parse(
      widget.page.svgData,
      pageId: widget.page.id,
      version: widget.page.version,
    );
    _document =
        widget.existingDocument ??
        DrawingDocument(
          id: '${widget.page.id}_${DateTime.now().millisecondsSinceEpoch}',
          pageId: widget.page.id,
          artworkVersion: widget.page.version,
          title: widget.page.title,
          updatedAt: DateTime.now(),
        );
  }

  @override
  void dispose() {
    _transformController.dispose();
    super.dispose();
  }

  Future<void> _persist() async {
    if (!_document.isEmpty || widget.existingDocument != null) {
      await widget.repository.saveCreation(_document);
    }
  }

  void _bumpRepaint() {
    _repaintVersion++;
    _persist();
  }

  void _handleTapUp(TapUpDetails details) {
    if (_activePointers.length > 1) return;
    if (_activeTool != ColoringTool.fill &&
        _activeTool != ColoringTool.eraser) {
      return;
    }

    final viewBoxPt = CoordinateMapper.screenToViewBox(
      screenPoint: details.localPosition,
      viewportMatrix: _transformController.value,
      canvasSize: _canvasSize,
      viewBox: _artwork.viewBox,
    );
    if (viewBoxPt == null) return;

    final regionId = RegionHitTester.hitTest(_artwork, viewBoxPt);
    if (regionId == null) return;

    final prev = _document.regionColors[regionId];
    final next = _activeTool == ColoringTool.eraser
        ? null
        : _selectedColor.toARGB32();
    if (prev == next) return;

    setState(() {
      _history.execute(
        FillRegionCommand(
          regionId: regionId,
          previousColor: prev,
          newColor: next,
        ),
        _document,
      );
      _bumpRepaint();
    });
  }

  void _undo() {
    if (!_history.canUndo) return;
    setState(() {
      _history.undo(_document);
      _bumpRepaint();
    });
  }

  void _redo() {
    if (!_history.canRedo) return;
    setState(() {
      _history.redo(_document);
      _bumpRepaint();
    });
  }

  void _resetZoom() {
    setState(() {
      _transformController.value = Matrix4.identity();
    });
  }

  Future<void> _confirmReset() async {
    if (_document.isEmpty) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Start Over?'),
        content: const Text(
          'This will clear your colors on this page. You can still tap Undo!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Keep'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      setState(() {
        _history.execute(ResetDrawingCommand(_document), _document);
        _bumpRepaint();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: Text(
          widget.page.title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            tooltip: 'Undo',
            iconSize: 28,
            onPressed: _history.canUndo ? _undo : null,
            icon: const Icon(Icons.undo_rounded),
          ),
          IconButton(
            tooltip: 'Redo',
            iconSize: 28,
            onPressed: _history.canRedo ? _redo : null,
            icon: const Icon(Icons.redo_rounded),
          ),
          IconButton(
            tooltip: 'Reset Zoom',
            iconSize: 26,
            onPressed: _resetZoom,
            icon: const Icon(Icons.center_focus_strong_rounded),
          ),
          IconButton(
            tooltip: 'Clear Page',
            iconSize: 26,
            onPressed: _document.isEmpty ? null : _confirmReset,
            icon: const Icon(Icons.delete_sweep_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth >= 720;
          if (isTablet) {
            return Row(
              children: [
                _buildTabletSideRail(),
                Expanded(child: _buildCanvasArea()),
              ],
            );
          }
          return Column(
            children: [
              Expanded(child: _buildCanvasArea()),
              _buildPhoneBottomTray(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCanvasArea() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          color: Colors.white,
          child: LayoutBuilder(
            builder: (context, box) {
              _canvasSize = Size(box.maxWidth, box.maxHeight);
              final allowViewerGestures =
                  _activeTool == ColoringTool.pan ||
                  _activePointers.length >= 2;

              return Listener(
                behavior: HitTestBehavior.opaque,
                onPointerDown: (e) {
                  _activePointers.add(e.pointer);
                  if (_activePointers.length >= 2) {
                    if (_activeStroke != null) {
                      setState(() => _activeStroke = null);
                    } else {
                      setState(() {});
                    }
                    return;
                  }
                  if (_activeTool == ColoringTool.brush ||
                      _activeTool == ColoringTool.eraser) {
                    final viewBoxPt = CoordinateMapper.screenToViewBox(
                      screenPoint: e.localPosition,
                      viewportMatrix: _transformController.value,
                      canvasSize: _canvasSize,
                      viewBox: _artwork.viewBox,
                    );
                    if (viewBoxPt != null) {
                      setState(() {
                        _activeStroke = BrushStroke(
                          id: 'stroke_${DateTime.now().microsecondsSinceEpoch}',
                          points: [viewBoxPt],
                          colorValue: _selectedColor.toARGB32(),
                          strokeWidth: _brushWidth,
                          isEraser: _activeTool == ColoringTool.eraser,
                        );
                      });
                    }
                  }
                },
                onPointerMove: (e) {
                  if (_activePointers.length >= 2) {
                    if (_activeStroke != null) {
                      setState(() => _activeStroke = null);
                    }
                    return;
                  }
                  if (_activeStroke == null) return;
                  final viewBoxPt = CoordinateMapper.screenToViewBox(
                    screenPoint: e.localPosition,
                    viewportMatrix: _transformController.value,
                    canvasSize: _canvasSize,
                    viewBox: _artwork.viewBox,
                  );
                  if (viewBoxPt != null) {
                    setState(() {
                      _activeStroke = _activeStroke!.copyWith(
                        points: [..._activeStroke!.points, viewBoxPt],
                      );
                    });
                  }
                },
                onPointerUp: (e) {
                  _activePointers.remove(e.pointer);
                  final finished = _activeStroke;
                  if (finished != null) {
                    setState(() {
                      _activeStroke = null;
                      _history.execute(AddStrokeCommand(finished), _document);
                      _bumpRepaint();
                    });
                  } else if (_activePointers.isEmpty) {
                    setState(() {});
                  }
                },
                onPointerCancel: (e) {
                  _activePointers.remove(e.pointer);
                  if (_activeStroke != null || _activePointers.isEmpty) {
                    setState(() => _activeStroke = null);
                  }
                },
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapUp: _handleTapUp,
                  child: InteractiveViewer(
                    transformationController: _transformController,
                    minScale: 1.0,
                    maxScale: 5.0,
                    panEnabled: allowViewerGestures,
                    scaleEnabled: allowViewerGestures,
                    child: CustomPaint(
                      size: _canvasSize,
                      painter: ColoringPainter(
                        artwork: _artwork,
                        document: _document,
                        activeStroke: _activeStroke,
                        repaintVersion: _repaintVersion,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneBottomTray() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ToolButton(
                icon: Icons.format_color_fill_rounded,
                label: 'Fill',
                selected: _activeTool == ColoringTool.fill,
                onTap: () => setState(() => _activeTool = ColoringTool.fill),
              ),
              _ToolButton(
                icon: Icons.brush_rounded,
                label: 'Brush',
                selected: _activeTool == ColoringTool.brush,
                onTap: () => setState(() => _activeTool = ColoringTool.brush),
              ),
              _ToolButton(
                icon: Icons.auto_fix_normal_rounded,
                label: 'Eraser',
                selected: _activeTool == ColoringTool.eraser,
                onTap: () => setState(() => _activeTool = ColoringTool.eraser),
              ),
              _ToolButton(
                icon: Icons.pan_tool_rounded,
                label: 'Move',
                selected: _activeTool == ColoringTool.pan,
                onTap: () => setState(() => _activeTool = ColoringTool.pan),
              ),
            ],
          ),
          if (_activeTool == ColoringTool.brush ||
              _activeTool == ColoringTool.eraser) ...[
            const SizedBox(height: 8),
            _buildBrushSizeRow(),
          ],
          const SizedBox(height: 10),
          SizedBox(
            height: 52,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: AppTheme.kidPalette.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final color = AppTheme.kidPalette[index];
                return _ColorSwatchButton(
                  color: color,
                  selected:
                      _selectedColor == color &&
                      _activeTool != ColoringTool.eraser,
                  onTap: () => setState(() {
                    _selectedColor = color;
                    if (_activeTool == ColoringTool.eraser ||
                        _activeTool == ColoringTool.pan) {
                      _activeTool = ColoringTool.fill;
                    }
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletSideRail() {
    return Container(
      width: 220,
      margin: const EdgeInsets.fromLTRB(12, 12, 0, 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [BoxShadow(color: Color(0x12000000), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _ToolButton(
                icon: Icons.format_color_fill_rounded,
                label: 'Fill',
                selected: _activeTool == ColoringTool.fill,
                onTap: () => setState(() => _activeTool = ColoringTool.fill),
              ),
              _ToolButton(
                icon: Icons.brush_rounded,
                label: 'Brush',
                selected: _activeTool == ColoringTool.brush,
                onTap: () => setState(() => _activeTool = ColoringTool.brush),
              ),
              _ToolButton(
                icon: Icons.auto_fix_normal_rounded,
                label: 'Eraser',
                selected: _activeTool == ColoringTool.eraser,
                onTap: () => setState(() => _activeTool = ColoringTool.eraser),
              ),
              _ToolButton(
                icon: Icons.pan_tool_rounded,
                label: 'Move',
                selected: _activeTool == ColoringTool.pan,
                onTap: () => setState(() => _activeTool = ColoringTool.pan),
              ),
            ],
          ),
          if (_activeTool == ColoringTool.brush ||
              _activeTool == ColoringTool.eraser) ...[
            const SizedBox(height: 12),
            _buildBrushSizeRow(),
          ],
          const SizedBox(height: 14),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: AppTheme.kidPalette.length,
              itemBuilder: (context, index) {
                final color = AppTheme.kidPalette[index];
                return _ColorSwatchButton(
                  color: color,
                  selected:
                      _selectedColor == color &&
                      _activeTool != ColoringTool.eraser,
                  onTap: () => setState(() {
                    _selectedColor = color;
                    if (_activeTool == ColoringTool.eraser ||
                        _activeTool == ColoringTool.pan) {
                      _activeTool = ColoringTool.fill;
                    }
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBrushSizeRow() {
    const sizes = [10.0, 20.0, 34.0];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: sizes.map((s) {
        final selected = _brushWidth == s;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Semantics(
            label: 'Brush size ${s.toInt()}',
            button: true,
            selected: selected,
            child: InkWell(
              onTap: () => setState(() => _brushWidth = s),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 44,
                height: 36,
                decoration: BoxDecoration(
                  color: selected ? AppTheme.sky.withValues(alpha: 0.16) : null,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: selected ? AppTheme.sky : Colors.grey.shade300,
                    width: 2,
                  ),
                ),
                alignment: Alignment.center,
                child: Container(
                  width: s * 0.6,
                  height: s * 0.6,
                  decoration: const BoxDecoration(
                    color: AppTheme.ink,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _ToolButton extends StatelessWidget {
  const _ToolButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          constraints: const BoxConstraints(minWidth: 68, minHeight: 52),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: selected
                ? AppTheme.primaryCoral.withValues(alpha: 0.15)
                : const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? AppTheme.primaryCoral : Colors.grey.shade300,
              width: 2,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: selected ? AppTheme.primaryCoral : AppTheme.ink,
                size: 24,
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: selected ? AppTheme.primaryCoral : AppTheme.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ColorSwatchButton extends StatelessWidget {
  const _ColorSwatchButton({
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? AppTheme.ink : Colors.white,
            width: selected ? 4 : 2.5,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.35),
              blurRadius: selected ? 8 : 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: selected
            ? const Icon(Icons.check_rounded, color: Colors.white, size: 22)
            : null,
      ),
    );
  }
}
