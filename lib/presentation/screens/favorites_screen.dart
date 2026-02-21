import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/characters_provider.dart';
import '../widgets/character_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoritesProvider>(
      builder: (context, provider, child) {
        if (provider.favorites.isEmpty) {
          return const _EmptyFavoritesWidget();
        }

        return Column(
          children: [
            _SortHeader(
              currentSort: provider.sortOption,
              onSortChanged: provider.setSortOption,
            ),
            Expanded(
              child: AnimatedList(
                key: ValueKey(provider.favorites.length),
                initialItemCount: provider.favorites.length,
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemBuilder: (context, index, animation) {
                  if (index >= provider.favorites.length) {
                    return const SizedBox.shrink();
                  }
                  final character = provider.favorites[index];
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(1, 0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOut,
                    )),
                    child: CharacterCard(
                      character: character,
                      isFavorite: true,
                      onFavoriteToggle: () async {
                        await provider.removeFromFavorites(character.id);
                        if (context.mounted) {
                          context.read<CharactersProvider>().refresh();
                        }
                      },
                      onRemove: () async {
                        await provider.removeFromFavorites(character.id);
                        if (context.mounted) {
                          context.read<CharactersProvider>().refresh();
                        }
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _EmptyFavoritesWidget extends StatelessWidget {
  const _EmptyFavoritesWidget();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.star_border,
              size: 80,
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'No favorites yet',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the star icon on any character\nto add them to your favorites',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SortHeader extends StatelessWidget {
  final SortOption currentSort;
  final ValueChanged<SortOption> onSortChanged;

  const _SortHeader({
    required this.currentSort,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'Sort by:',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(width: 8),
          PopupMenuButton<SortOption>(
            initialValue: currentSort,
            onSelected: onSortChanged,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.5),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _getSortLabel(currentSort),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_drop_down, size: 20),
                ],
              ),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: SortOption.name,
                child: Text('Name'),
              ),
              const PopupMenuItem(
                value: SortOption.status,
                child: Text('Status'),
              ),
              const PopupMenuItem(
                value: SortOption.species,
                child: Text('Species'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getSortLabel(SortOption option) {
    switch (option) {
      case SortOption.name:
        return 'Name';
      case SortOption.status:
        return 'Status';
      case SortOption.species:
        return 'Species';
    }
  }
}
