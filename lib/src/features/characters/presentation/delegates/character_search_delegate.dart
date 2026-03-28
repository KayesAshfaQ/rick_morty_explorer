import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fuzzy_bolt/fuzzy_bolt.dart';
import '../../domain/entities/character.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/favorites/favorites_event.dart';
import '../bloc/favorites/favorites_state.dart';
import '../pages/character_detail_page.dart';
import '../widgets/character_card.dart';
import '../widgets/character_card_shimmer.dart';

class CharacterSearchDelegate extends SearchDelegate<Character?> {
  final List<Character> allCharacters;

  CharacterSearchDelegate({required this.allCharacters});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          onPressed: () {
            query = '';
          },
          icon: const Icon(Icons.clear),
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults(context);
  }

  Widget _buildSearchResults(BuildContext context) {
    if (query.isEmpty) {
      return const Center(
        child: Text('Search for your favorite characters'),
      );
    }

    return FutureBuilder<List<FuzzyResult<Character>>>(
      future: FuzzyBolt.searchWithTextProcessing<Character>(
        allCharacters,
        query,
        selectors: [
          (c) => c.name,
          (c) => c.name.split(' ').length > 1 ? c.name.split(' ')[1] : '',
          (c) => c.name.split(' ').length > 2 ? c.name.split(' ')[2] : '',
          (c) => c.name.split(' ').length > 3 ? c.name.split(' ')[3] : '',
        ],
        enableStemming: true,
        strictThreshold: 0.5, // Allow more partial/fuzzy matches
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _ShimmerGrid();
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.search_off, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                Text(
                  'No results found for "$query"',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          );
        }

        final results = snapshot.data!.map((f) => f.item).toList();

        return BlocBuilder<FavoritesBloc, FavoritesState>(
          builder: (context, favState) {
            final favoriteIds = favState.maybeWhen(
              loaded: (favorites) => favorites.map((c) => c.id).toSet(),
              orElse: () => <int>{},
            );

            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: results.length,
              itemBuilder: (context, index) {
                final character = results[index];
                final isFav = favoriteIds.contains(character.id);
                final heroTag = 'search-character-${character.id}';

                return CharacterCard(
                  character: character,
                  heroTag: heroTag,
                  isFavorite: isFav,
                  onFavoriteToggle: () {
                    context.read<FavoritesBloc>().add(
                          FavoritesEvent.toggleFavorite(character.id),
                        );
                  },
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CharacterDetailPage(
                          character: character,
                          heroTag: heroTag,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}

class _ShimmerGrid extends StatelessWidget {
  const _ShimmerGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: 6,
      itemBuilder: (context, index) => const CharacterCardShimmer(),
    );
  }
}
