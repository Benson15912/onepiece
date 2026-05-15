import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:onepiece/data/models/card_model.dart';
import 'package:onepiece/providers/card_provider.dart';
import 'package:onepiece/providers/deck_provider.dart';

class DeckListScreen extends ConsumerWidget {
  const DeckListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final decks = ref.watch(deckListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Decks')),
      body: decks.isEmpty
          ? const Center(
              child: Text('No decks yet.\nTap + to create one.',
                  textAlign: TextAlign.center))
          : ListView.builder(
              itemCount: decks.length,
              itemBuilder: (context, i) {
                final deck = decks[i];
                return ListTile(
                  title: Text(deck.title),
                  subtitle: Text(
                      'Leader: ${deck.leader.name} · ${deck.totalCards}/50 cards'),
                  trailing: deck.isValid
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : Text(
                          '${deck.totalCards}/50',
                          style: const TextStyle(color: Colors.orange),
                        ),
                  onLongPress: () =>
                      _confirmDelete(context, ref, deck.id, deck.title),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateDeckDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _showCreateDeckDialog(
      BuildContext context, WidgetRef ref) async {
    List<CardModel> leaders;
    try {
      final cards = await ref.read(setCardsProvider.future);
      leaders = cards.where((c) => c.type == CardType.leader).toList();
    } catch (_) {
      leaders = [];
    }

    if (leaders.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Select a set in Browse first to load leader cards.'),
          ),
        );
      }
      return;
    }

    final titleController = TextEditingController();
    CardModel? selectedLeader;

    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('New Deck'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Deck Name'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<CardModel>(
                decoration: const InputDecoration(labelText: 'Leader'),
                value: selectedLeader,
                onChanged: (v) => setState(() => selectedLeader = v),
                items: leaders
                    .map((c) => DropdownMenuItem(
                          value: c,
                          child: Text(c.name),
                        ))
                    .toList(),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: selectedLeader == null ||
                      titleController.text.trim().isEmpty
                  ? null
                  : () {
                      ref.read(deckListProvider.notifier).createDeck(
                            titleController.text.trim(),
                            selectedLeader!,
                          );
                      Navigator.pop(context);
                    },
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    String deckId,
    String title,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Deck'),
        content: Text('Delete "$title"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      ref.read(deckListProvider.notifier).deleteDeck(deckId);
    }
  }
}
