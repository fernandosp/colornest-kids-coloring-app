import 'package:material_ui/material_ui.dart';

import '../../app/app_theme.dart';
import '../../coloring_engine/coloring_painter.dart';
import '../../coloring_engine/drawing_document.dart';
import '../../coloring_engine/svg_artwork.dart';
import '../coloring/coloring_studio_screen.dart';
import '../library/starter_catalog.dart';
import 'creations_repository.dart';

class CreationsScreen extends StatefulWidget {
  const CreationsScreen({super.key, required this.repository});

  final CreationsRepository repository;

  @override
  State<CreationsScreen> createState() => _CreationsScreenState();
}

class _CreationsScreenState extends State<CreationsScreen> {
  late Future<List<DrawingDocument>> _future;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _future = widget.repository.listCreations();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Creations',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: FutureBuilder<List<DrawingDocument>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snapshot.data ?? const [];
          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.brush_rounded,
                      size: 64,
                      color: AppTheme.primaryCoral.withValues(alpha: 0.7),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'No saved drawings yet!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.ink,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Pick any picture from the library to start coloring.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppTheme.inkMuted, fontSize: 15),
                    ),
                  ],
                ),
              ),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final isTablet = constraints.maxWidth >= 720;
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isTablet ? 3 : 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final doc = items[index];
                  final page = StarterCatalog.findById(doc.pageId);
                  if (page == null) return const SizedBox.shrink();
                  final artwork = SvgArtworkParser.parse(
                    page.svgData,
                    pageId: page.id,
                    version: page.version,
                  );

                  return InkWell(
                    borderRadius: BorderRadius.circular(22),
                    onTap: () async {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ColoringStudioScreen(
                            page: page,
                            repository: widget.repository,
                            existingDocument: doc,
                          ),
                        ),
                      );
                      if (mounted) {
                        setState(_reload);
                      }
                    },
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Expanded(
                              child: CustomPaint(
                                size: Size.infinite,
                                painter: ColoringPainter(
                                  artwork: artwork,
                                  document: doc,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              doc.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
