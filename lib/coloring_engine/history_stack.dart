import 'drawing_document.dart';

abstract class DrawingCommand {
  void apply(DrawingDocument doc);
  void revert(DrawingDocument doc);
}

class FillRegionCommand implements DrawingCommand {
  FillRegionCommand({
    required this.regionId,
    required this.previousColor,
    required this.newColor,
  });

  final String regionId;
  final int? previousColor;
  final int? newColor;

  @override
  void apply(DrawingDocument doc) {
    if (newColor == null) {
      doc.regionColors.remove(regionId);
    } else {
      doc.regionColors[regionId] = newColor!;
    }
    doc.updatedAt = DateTime.now();
  }

  @override
  void revert(DrawingDocument doc) {
    if (previousColor == null) {
      doc.regionColors.remove(regionId);
    } else {
      doc.regionColors[regionId] = previousColor!;
    }
    doc.updatedAt = DateTime.now();
  }
}

class AddStrokeCommand implements DrawingCommand {
  AddStrokeCommand(this.stroke);
  final BrushStroke stroke;

  @override
  void apply(DrawingDocument doc) {
    doc.strokes.add(stroke);
    doc.updatedAt = DateTime.now();
  }

  @override
  void revert(DrawingDocument doc) {
    doc.strokes.removeWhere((s) => s.id == stroke.id);
    doc.updatedAt = DateTime.now();
  }
}

class ResetDrawingCommand implements DrawingCommand {
  ResetDrawingCommand(DrawingDocument doc)
    : _previousRegions = Map<String, int>.from(doc.regionColors),
      _previousStrokes = List<BrushStroke>.from(doc.strokes);

  final Map<String, int> _previousRegions;
  final List<BrushStroke> _previousStrokes;

  @override
  void apply(DrawingDocument doc) {
    doc.regionColors.clear();
    doc.strokes.clear();
    doc.updatedAt = DateTime.now();
  }

  @override
  void revert(DrawingDocument doc) {
    doc.regionColors
      ..clear()
      ..addAll(_previousRegions);
    doc.strokes
      ..clear()
      ..addAll(_previousStrokes);
    doc.updatedAt = DateTime.now();
  }
}

class HistoryStack {
  HistoryStack({this.maxEntries = 100});

  final int maxEntries;
  final List<DrawingCommand> _undoStack = [];
  final List<DrawingCommand> _redoStack = [];

  bool get canUndo => _undoStack.isNotEmpty;
  bool get canRedo => _redoStack.isNotEmpty;
  int get undoCount => _undoStack.length;
  int get redoCount => _redoStack.length;

  void execute(DrawingCommand command, DrawingDocument doc) {
    command.apply(doc);
    _undoStack.add(command);
    if (_undoStack.length > maxEntries) {
      _undoStack.removeAt(0);
    }
    _redoStack.clear();
  }

  bool undo(DrawingDocument doc) {
    if (_undoStack.isEmpty) return false;
    final cmd = _undoStack.removeLast();
    cmd.revert(doc);
    _redoStack.add(cmd);
    return true;
  }

  bool redo(DrawingDocument doc) {
    if (_redoStack.isEmpty) return false;
    final cmd = _redoStack.removeLast();
    cmd.apply(doc);
    _undoStack.add(cmd);
    return true;
  }

  void clear() {
    _undoStack.clear();
    _redoStack.clear();
  }
}
