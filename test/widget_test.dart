import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_coloring_app/coloring_engine/drawing_document.dart';
import 'package:kids_coloring_app/features/creations/creations_repository.dart';
import 'package:kids_coloring_app/main.dart';

class _InMemoryCreationsRepository implements CreationsRepository {
  final Map<String, DrawingDocument> _store = {};

  @override
  Future<void> deleteCreation(String id) async {
    _store.remove(id);
  }

  @override
  Future<List<DrawingDocument>> listCreations() async {
    final list = _store.values.toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return list;
  }

  @override
  Future<DrawingDocument?> loadCreation(String id) async => _store[id];

  @override
  Future<void> saveCreation(DrawingDocument doc) async {
    _store[doc.id] = doc;
  }
}

void main() {
  testWidgets('Phone journey: browse theme, color page, undo/redo, and save', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final repo = _InMemoryCreationsRepository();
    await tester.pumpWidget(ColorNestApp(repository: repo));
    await tester.pumpAndSettle();

    expect(find.text('ColorNest'), findsOneWidget);
    expect(find.text('Animals'), findsOneWidget);

    await tester.tap(find.text('Animals'));
    await tester.pumpAndSettle();

    expect(find.text('Friendly Cat'), findsOneWidget);
    await tester.tap(find.text('Friendly Cat'));
    await tester.pumpAndSettle();

    // Tap center of canvas to fill the cat's head/body
    final canvas = find.byType(InteractiveViewer);
    expect(canvas, findsOneWidget);
    await tester.tapAt(tester.getCenter(canvas));
    await tester.pumpAndSettle();

    // Verify Undo & Redo work
    await tester.tap(find.byTooltip('Undo'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Redo'));
    await tester.pumpAndSettle();

    // Switch to Brush tool and draw a stroke
    await tester.tap(find.text('Brush'));
    await tester.pumpAndSettle();
    await tester.drag(canvas, const Offset(80, 40));
    await tester.pumpAndSettle();

    final savedDocs = await repo.listCreations();
    expect(savedDocs, isNotEmpty);
    expect(savedDocs.first.strokes, isNotEmpty);

    // Navigate back to Theme -> Home -> My Creations
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('My Creations'));
    await tester.pumpAndSettle();
    expect(find.text('Friendly Cat'), findsOneWidget);
  });

  testWidgets('Tablet layout and Parent Gate check', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1024, 768));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final repo = _InMemoryCreationsRepository();
    await tester.pumpWidget(ColorNestApp(repository: repo));
    await tester.pumpAndSettle();

    // Open Parent Gate
    await tester.tap(find.text('Parents'));
    await tester.pumpAndSettle();
    expect(find.text('Parent Check'), findsOneWidget);

    // Solve the math prompt dynamically
    final promptFinder = find.textContaining('What is ');
    final promptText = tester.widget<Text>(promptFinder).data!;
    final match = RegExp(r'What is (\d+) \+ (\d+)\?').firstMatch(promptText)!;
    final sum = int.parse(match.group(1)!) + int.parse(match.group(2)!);

    await tester.enterText(find.byType(EditableText), sum.toString());
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Parent Area & Print Studio'), findsOneWidget);
    expect(find.text('Print PDF'), findsOneWidget);
  });
}
