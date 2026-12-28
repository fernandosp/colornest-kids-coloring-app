import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../../coloring_engine/drawing_document.dart';

abstract class CreationsRepository {
  Future<List<DrawingDocument>> listCreations();
  Future<void> saveCreation(DrawingDocument doc);
  Future<DrawingDocument?> loadCreation(String id);
  Future<void> deleteCreation(String id);
}

class LocalCreationsRepository implements CreationsRepository {
  LocalCreationsRepository({this.overrideDirectory});

  final Directory? overrideDirectory;
  final Map<String, DrawingDocument> _webFallbackStore = {};

  Future<Directory?> _getStorageDir() async {
    if (overrideDirectory != null) {
      if (!await overrideDirectory!.exists()) {
        await overrideDirectory!.create(recursive: true);
      }
      return overrideDirectory;
    }
    if (kIsWeb) return null;
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory('${base.path}/creations');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  @override
  Future<List<DrawingDocument>> listCreations() async {
    final dir = await _getStorageDir();
    if (dir == null) {
      final list = _webFallbackStore.values.toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return list;
    }

    final docs = <DrawingDocument>[];
    await for (final entity in dir.list()) {
      if (entity is File && entity.path.endsWith('.json')) {
        try {
          final raw = await entity.readAsString();
          final json = jsonDecode(raw) as Map<String, dynamic>;
          docs.add(DrawingDocument.fromJson(json));
        } catch (_) {
          // Skip corrupted file without crashing gallery
        }
      }
    }
    docs.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return docs;
  }

  @override
  Future<void> saveCreation(DrawingDocument doc) async {
    final dir = await _getStorageDir();
    if (dir == null) {
      _webFallbackStore[doc.id] = doc;
      return;
    }
    final file = File('${dir.path}/${doc.id}.json');
    final tmp = File('${dir.path}/${doc.id}.json.tmp');
    await tmp.writeAsString(jsonEncode(doc.toJson()));
    await tmp.rename(file.path);
  }

  @override
  Future<DrawingDocument?> loadCreation(String id) async {
    final dir = await _getStorageDir();
    if (dir == null) return _webFallbackStore[id];
    final file = File('${dir.path}/$id.json');
    if (!await file.exists()) return null;
    try {
      final raw = await file.readAsString();
      return DrawingDocument.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> deleteCreation(String id) async {
    final dir = await _getStorageDir();
    if (dir == null) {
      _webFallbackStore.remove(id);
      return;
    }
    final file = File('${dir.path}/$id.json');
    if (await file.exists()) {
      await file.delete();
    }
  }
}
