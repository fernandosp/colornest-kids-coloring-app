import 'dart:ui';

class BrushStroke {
  const BrushStroke({
    required this.id,
    required this.points,
    required this.colorValue,
    required this.strokeWidth,
    this.isEraser = false,
  });

  final String id;
  final List<Offset> points;
  final int colorValue;
  final double strokeWidth;
  final bool isEraser;

  BrushStroke copyWith({List<Offset>? points}) {
    return BrushStroke(
      id: id,
      points: points ?? this.points,
      colorValue: colorValue,
      strokeWidth: strokeWidth,
      isEraser: isEraser,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'points': points.map((p) => [p.dx, p.dy]).toList(),
    'colorValue': colorValue,
    'strokeWidth': strokeWidth,
    'isEraser': isEraser,
  };

  factory BrushStroke.fromJson(Map<String, dynamic> json) {
    final rawPts = (json['points'] as List<dynamic>? ?? const []);
    return BrushStroke(
      id: json['id'] as String,
      points: rawPts
          .map(
            (e) => Offset((e[0] as num).toDouble(), (e[1] as num).toDouble()),
          )
          .toList(),
      colorValue: json['colorValue'] as int,
      strokeWidth: (json['strokeWidth'] as num).toDouble(),
      isEraser: json['isEraser'] as bool? ?? false,
    );
  }
}

class DrawingDocument {
  DrawingDocument({
    required this.id,
    required this.pageId,
    required this.artworkVersion,
    required this.title,
    required this.updatedAt,
    Map<String, int>? regionColors,
    List<BrushStroke>? strokes,
  }) : regionColors = regionColors ?? <String, int>{},
       strokes = strokes ?? <BrushStroke>[];

  static const int currentSchemaVersion = 1;

  final String id;
  final String pageId;
  final int artworkVersion;
  final String title;
  DateTime updatedAt;
  final Map<String, int> regionColors;
  final List<BrushStroke> strokes;

  bool get isEmpty => regionColors.isEmpty && strokes.isEmpty;

  Map<String, dynamic> toJson() => {
    'schemaVersion': currentSchemaVersion,
    'id': id,
    'pageId': pageId,
    'artworkVersion': artworkVersion,
    'title': title,
    'updatedAt': updatedAt.toIso8601String(),
    'regionColors': regionColors,
    'strokes': strokes.map((s) => s.toJson()).toList(),
  };

  factory DrawingDocument.fromJson(Map<String, dynamic> json) {
    final rawRegions =
        (json['regionColors'] as Map<String, dynamic>? ?? const {});
    final rawStrokes = (json['strokes'] as List<dynamic>? ?? const []);
    return DrawingDocument(
      id: json['id'] as String,
      pageId: json['pageId'] as String,
      artworkVersion: json['artworkVersion'] as int? ?? 1,
      title: json['title'] as String? ?? 'Drawing',
      updatedAt:
          DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
      regionColors: rawRegions.map((k, v) => MapEntry(k, (v as num).toInt())),
      strokes: rawStrokes
          .map((e) => BrushStroke.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
