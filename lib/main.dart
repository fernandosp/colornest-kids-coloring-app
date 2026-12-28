import 'package:material_ui/material_ui.dart';

import 'app/app_theme.dart';
import 'features/creations/creations_repository.dart';
import 'features/library/library_screens.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final repository = LocalCreationsRepository();
  runApp(ColorNestApp(repository: repository));
}

class ColorNestApp extends StatelessWidget {
  const ColorNestApp({super.key, required this.repository});

  final CreationsRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ColorNest',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: LibraryHomeScreen(repository: repository),
    );
  }
}
