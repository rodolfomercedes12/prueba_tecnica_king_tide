import 'package:flutter/material.dart';
import 'features/characters/presentation/store/character_store.dart';
import 'features/movies/presentation/pages/movie_page.dart';
import 'injection_container.dart' as di;
import 'features/characters/presentation/pages/character_list_page.dart';
import 'features/characters/presentation/pages/character_detail_page.dart';
import 'features/characters/domain/entities/character.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await di.initDependencies();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);

  final store = di.sl<CharacterStore>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Futurama & Movies Explorer',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 2,
        ),
      ),
      home: CharacterListPage(store: store),
      routes: {
        '/detail': (context) {
          final character =
              ModalRoute.of(context)!.settings.arguments as Character;
          return CharacterDetailPage(character: character, store: store);
        },
        '/movies': (_) => const MoviePage(),
      },
    );
  }
}
