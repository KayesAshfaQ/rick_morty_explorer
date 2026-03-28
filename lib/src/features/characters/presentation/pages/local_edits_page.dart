import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../bloc/local_edits/local_edits_bloc.dart';
import '../bloc/local_edits/local_edits_event.dart';
import '../bloc/local_edits/local_edits_state.dart';
import '../bloc/character_list/character_list_bloc.dart';
import '../bloc/character_list/character_list_event.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/favorites/favorites_event.dart';
import 'character_detail_page.dart';

class LocalEditsPage extends StatelessWidget {
  const LocalEditsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Edits'),
        actions: [
          BlocBuilder<LocalEditsBloc, LocalEditsState>(
            builder: (context, state) {
              final hasEdits = state.maybeWhen(
                loaded: (edits) => edits.isNotEmpty,
                orElse: () => false,
              );

              if (!hasEdits) return const SizedBox.shrink();

              return IconButton(
                icon: const Icon(Icons.delete_sweep),
                tooltip: 'Reset All',
                onPressed: () => _showResetAllDialog(context),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<LocalEditsBloc, LocalEditsState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => const Center(child: CircularProgressIndicator()),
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
                      context.read<LocalEditsBloc>().add(
                        const LocalEditsEvent.load(),
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
            loaded: (edits) {
              if (edits.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.edit_note,
                        size: 72,
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No local edits yet',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Edit a character to see it listed here.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 12),
                itemCount: edits.length,
                separatorBuilder: (context, index) => const Divider(indent: 16),
                itemBuilder: (context, index) {
                  final character = edits[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: CachedNetworkImageProvider(character.image),
                    ),
                    title: Text(
                      character.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('${character.species} • ${character.status}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.close),
                      tooltip: 'Remove Edit',
                      onPressed: () {
                        context.read<LocalEditsBloc>().add(
                              LocalEditsEvent.resetOne(character.id),
                            );
                        // Notify other Blocs about the reset
                        context.read<CharacterListBloc>().add(
                              CharacterListEvent.refreshCharacter(character.id),
                            );
                        context.read<FavoritesBloc>().add(const FavoritesEvent.loadFavorites());
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${character.name} reset to original'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CharacterDetailPage(
                            character: character,
                            heroTag: 'edit-character-${character.id}',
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
      ),
    );
  }

  void _showResetAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset All Edits?'),
        content: const Text(
          'This will remove all your local modifications and revert characters to their original API data. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton.tonal(
            onPressed: () {
              context.read<LocalEditsBloc>().add(const LocalEditsEvent.resetAll());
              // Notify other Blocs about the mass reset
              context.read<CharacterListBloc>().add(const CharacterListEvent.refreshCharacters());
              context.read<FavoritesBloc>().add(const FavoritesEvent.loadFavorites());
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All characters reset to original')),
              );
            },
            child: const Text('Reset All'),
          ),
        ],
      ),
    );
  }
}
