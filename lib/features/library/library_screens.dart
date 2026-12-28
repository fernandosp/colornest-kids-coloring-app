import 'package:material_ui/material_ui.dart';

import '../../app/app_theme.dart';
import '../../coloring_engine/coloring_painter.dart';
import '../../coloring_engine/svg_artwork.dart';
import '../coloring/coloring_studio_screen.dart';
import '../creations/creations_repository.dart';
import '../creations/creations_screen.dart';
import '../parent/parent_gate_and_hub.dart';
import 'coloring_theme.dart';
import 'starter_catalog.dart';

class LibraryHomeScreen extends StatelessWidget {
  const LibraryHomeScreen({super.key, required this.repository});

  final CreationsRepository repository;

  Future<void> _openParentArea(BuildContext context) async {
    final passed = await showDialog<bool>(
      context: context,
      builder: (_) => const ParentGateDialog(),
    );
    if (passed == true && context.mounted) {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ParentHubScreen(repository: repository),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppTheme.primaryCoral,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.palette_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 8),
            const Flexible(
              child: Text(
                'ColorNest',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 22),
              ),
            ),
          ],
        ),
        actions: [
          Semantics(
            label: 'Parent Area',
            button: true,
            child: TextButton.icon(
              onPressed: () => _openParentArea(context),
              icon: const Icon(Icons.lock_outline_rounded, size: 20),
              label: const Text('Parents'),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth >= 720;
          final crossAxisCount = isTablet ? 3 : 2;
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(22),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              CreationsScreen(repository: repository),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFE6DF), Color(0xFFFFF4D6)],
                        ),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: AppTheme.primaryCoral.withValues(alpha: 0.35),
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryCoral,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.collections_rounded,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'My Creations',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.ink,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Reopen your saved drawings',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppTheme.inkMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: AppTheme.ink,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(18, 4, 18, 10),
                  child: Text(
                    'Pick a Theme',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.ink,
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: isTablet ? 1.25 : 0.98,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final theme = StarterCatalog.themes[index];
                    final count = StarterCatalog.pagesForTheme(theme.id).length;
                    return _ThemeCard(
                      theme: theme,
                      pageCount: count,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ThemePagesScreen(
                              theme: theme,
                              repository: repository,
                            ),
                          ),
                        );
                      },
                    );
                  }, childCount: StarterCatalog.themes.length),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ThemeCard extends StatelessWidget {
  const _ThemeCard({
    required this.theme,
    required this.pageCount,
    required this.onTap,
  });

  final ThemeInfo theme;
  final int pageCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: theme.backgroundColor,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: theme.color.withValues(alpha: 0.35),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: theme.color,
                shape: BoxShape.circle,
              ),
              child: Icon(theme.icon, color: Colors.white, size: 28),
            ),
            const SizedBox(height: 10),
            Text(
              theme.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: AppTheme.ink,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '$pageCount pages',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppTheme.inkMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ThemePagesScreen extends StatelessWidget {
  const ThemePagesScreen({
    super.key,
    required this.theme,
    required this.repository,
  });

  final ThemeInfo theme;
  final CreationsRepository repository;

  @override
  Widget build(BuildContext context) {
    final pages = StarterCatalog.pagesForTheme(theme.id);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          theme.title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth >= 720;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isTablet ? 3 : 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.88,
            ),
            itemCount: pages.length,
            itemBuilder: (context, index) {
              final page = pages[index];
              final artwork = SvgArtworkParser.parse(
                page.svgData,
                pageId: page.id,
                version: page.version,
              );
              return InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ColoringStudioScreen(
                        page: page,
                        repository: repository,
                      ),
                    ),
                  );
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
                              document: null,
                              blankOutlineOnly: true,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          page.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.ink,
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
      ),
    );
  }
}
