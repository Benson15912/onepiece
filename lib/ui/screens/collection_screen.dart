import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:onepiece/providers/collection_provider.dart';
import 'package:onepiece/ui/screens/card_detail_screen.dart';

class CollectionScreen extends ConsumerWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(collectionProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Collection'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text('${entries.length} cards',
                  style: Theme.of(context).textTheme.bodyMedium),
            ),
          ),
        ],
      ),
      body: entries.isEmpty
          ? const Center(child: Text('No cards in collection yet.\nBrowse cards to add some.', textAlign: TextAlign.center))
          : ListView.builder(
              itemCount: entries.length,
              itemBuilder: (context, i) {
                final entry = entries[i];
                return ListTile(
                  title: Text(entry.card.name),
                  subtitle: Text(
                      '${entry.card.cardId} · ${entry.condition.name}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () => ref
                            .read(collectionProvider.notifier)
                            .decrementCard(entry.id),
                      ),
                      Text('${entry.quantity}',
                          style: const TextStyle(fontSize: 16)),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () => ref
                            .read(collectionProvider.notifier)
                            .addCard(entry.card),
                      ),
                    ],
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CardDetailScreen(card: entry.card),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
