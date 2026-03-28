import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'src/core/di/injection_container.dart' as di;
import 'src/features/characters/presentation/bloc/character_list/character_list_bloc.dart';
import 'src/features/characters/presentation/bloc/favorites/favorites_bloc.dart';
import 'src/features/characters/presentation/bloc/favorites/favorites_event.dart';
import 'src/features/characters/presentation/pages/character_list_page.dart';
import 'src/features/characters/presentation/pages/favorites_page.dart';
import 'src/features/characters/presentation/pages/local_edits_page.dart';
import 'src/features/characters/presentation/bloc/local_edits/local_edits_bloc.dart';
import 'src/features/characters/presentation/bloc/local_edits/local_edits_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await di.init();
  runApp(const RickMortyApp());
}

class RickMortyApp extends StatelessWidget {
  const RickMortyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<CharacterListBloc>()),
        BlocProvider(
          create: (_) => di.sl<FavoritesBloc>()
            ..add(const FavoritesEvent.loadFavorites()),
        ),
        BlocProvider(
          create: (_) => di.sl<LocalEditsBloc>()
            ..add(const LocalEditsEvent.load()),
        ),
      ],
      child: MaterialApp(
        title: 'Rick and Morty Explorer',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
        ),
        themeMode: ThemeMode.system,
        home: const _MainShell(),
      ),
    );
  }
}

class _MainShell extends StatefulWidget {
  const _MainShell();

  @override
  State<_MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<_MainShell> {
  int _currentIndex = 0;

  static const _pages = [
    CharacterListPage(),
    FavoritesPage(),
    LocalEditsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Characters',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note),
            label: 'My Edits',
          ),
        ],
      ),
    );
  }
}
