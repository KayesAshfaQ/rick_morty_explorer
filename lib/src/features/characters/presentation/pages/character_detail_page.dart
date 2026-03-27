import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/character.dart';
import '../bloc/character_list_bloc.dart';
import '../bloc/character_list_event.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/favorites/favorites_event.dart';
import '../bloc/favorites/favorites_state.dart';
import '../bloc/local_edits/local_edits_bloc.dart';
import '../bloc/local_edits/local_edits_event.dart';
import '../widgets/edit_character_dialog.dart';

class CharacterDetailPage extends StatefulWidget {
  final Character character;
  final Object heroTag;

  const CharacterDetailPage({
    super.key,
    required this.character,
    required this.heroTag,
  });

  @override
  State<CharacterDetailPage> createState() => _CharacterDetailPageState();
}

class _CharacterDetailPageState extends State<CharacterDetailPage> {
  late Character _character;

  @override
  void initState() {
    super.initState();
    _character = widget.character;
  }

  Future<void> _openEditDialog() async {
    final updated = await showEditCharacterDialog(context, _character);
    if (updated != null && mounted) {
      setState(() => _character = updated);
      // Propagate the change to the character list immediately (no API refetch)
      context.read<CharacterListBloc>().add(
        CharacterListEvent.characterUpdated(updated),
      );
      // Also update favorites and local edits tab if they are active
      context.read<FavoritesBloc>().add(const FavoritesEvent.loadFavorites());
      context.read<LocalEditsBloc>().add(const LocalEditsEvent.load());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, favState) {
        final isFavorite = favState.maybeWhen(
          loaded: (favorites) => favorites.any((c) => c.id == _character.id),
          orElse: () => false,
        );

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                stretch: true,
                actions: [
                  IconButton(
                    tooltip: 'Edit character',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: _openEditDialog,
                  ),
                  IconButton(
                    tooltip: isFavorite
                        ? 'Remove from favorites'
                        : 'Add to favorites',
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : null,
                    ),
                    onPressed: () {
                      context.read<FavoritesBloc>().add(
                        FavoritesEvent.toggleFavorite(_character.id),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  stretchModes: const [
                    StretchMode.zoomBackground,
                    StretchMode.fadeTitle,
                  ],
                  background: Hero(
                    tag: widget.heroTag,
                    child: CachedNetworkImage(
                      imageUrl: _character.image,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: colorScheme.surfaceContainerHighest,
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: colorScheme.surfaceContainerHighest,
                        child: const Icon(Icons.broken_image, size: 64),
                      ),
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      Text(
                        _character.name,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Status badge
                      _StatusBadge(status: _character.status),
                      const SizedBox(height: 24),

                      // Divider + detail rows
                      const Divider(),
                      const SizedBox(height: 8),

                      _DetailRow(label: 'Species', value: _character.species),
                      _DetailRow(
                        label: 'Type',
                        value: _character.type.isEmpty
                            ? 'Unknown'
                            : _character.type,
                      ),
                      _DetailRow(label: 'Gender', value: _character.gender),
                      _DetailRow(label: 'Origin', value: _character.originName),
                      _DetailRow(
                        label: 'Location',
                        value: _character.locationName,
                        isLast: true,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Private helper widgets
// ---------------------------------------------------------------------------

class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  Color _dotColor() {
    switch (status.toLowerCase()) {
      case 'alive':
        return Colors.green;
      case 'dead':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(shape: BoxShape.circle, color: _dotColor()),
        ),
        const SizedBox(width: 8),
        Text(
          status,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: _dotColor(),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;

  const _DetailRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 90,
                child: Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  value,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (!isLast) const Divider(height: 1),
      ],
    );
  }
}
