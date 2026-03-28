import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/character_list_bloc.dart';
import '../bloc/character_list_event.dart';
import '../bloc/character_list_state.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/favorites/favorites_event.dart';
import '../bloc/favorites/favorites_state.dart';
import '../delegates/character_search_delegate.dart';
import '../widgets/character_card.dart';
import '../widgets/character_card_shimmer.dart';
import 'character_detail_page.dart';

class CharacterListPage extends StatefulWidget {
  const CharacterListPage({super.key});

  @override
  State<CharacterListPage> createState() => _CharacterListPageState();
}

class _CharacterListPageState extends State<CharacterListPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    // Fetch initial characters on load
    context.read<CharacterListBloc>().add(const FetchInitialCharacters());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<CharacterListBloc>().add(const FetchNextPage());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rick and Morty Explorer'),
        centerTitle: true,
        actions: [
          BlocBuilder<CharacterListBloc, CharacterListState>(
            builder: (context, state) {
              return state.maybeWhen(
                loaded: (characters, _, _, _) => IconButton(
                  onPressed: () {
                    showSearch(
                      context: context,
                      delegate: CharacterSearchDelegate(
                        allCharacters: characters,
                      ),
                    );
                  },
                  icon: const Icon(Icons.search),
                ),
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<CharacterListBloc, CharacterListState>(
        builder: (context, state) {
          return state.when(
            initial: () => const _ShimmerGrid(),
            loading: () => const _ShimmerGrid(),
            error: (message) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<CharacterListBloc>().add(
                        const FetchInitialCharacters(),
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
            loaded: (characters, currentPage, hasReachedMax, isFetchingNextPage) {
              if (characters.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.search_off,
                        size: 48,
                        color: Colors.grey,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No characters found.',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          context.read<CharacterListBloc>().add(
                            const FetchInitialCharacters(),
                          );
                        },
                        child: const Text('Refresh'),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<CharacterListBloc>().add(
                    const RefreshCharacters(),
                  );
                },
                child: BlocBuilder<FavoritesBloc, FavoritesState>(
                  builder: (context, favState) {
                    final favoriteIds = favState.maybeWhen(
                      loaded: (favorites) => favorites.map((c) => c.id).toSet(),
                      orElse: () => <int>{},
                    );

                    return CustomScrollView(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverPadding(
                          padding: const EdgeInsets.all(12.0),
                          sliver: SliverGrid(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.75,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                ),
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              final character = characters[index];
                              final isFav = favoriteIds.contains(character.id);
                              final heroTag = 'list-character-${character.id}';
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
                            }, childCount: characters.length),
                          ),
                        ),
                        if (!hasReachedMax)
                          const SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 24.0),
                              child: Center(child: CircularProgressIndicator()),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ShimmerGrid extends StatelessWidget {
  const _ShimmerGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: 8,
      itemBuilder: (context, index) => const CharacterCardShimmer(),
    );
  }
}
