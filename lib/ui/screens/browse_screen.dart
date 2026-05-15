import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:onepiece/providers/card_provider.dart';
import 'package:onepiece/ui/screens/card_detail_screen.dart';
import 'package:onepiece/ui/widgets/card_view.dart';

class BrowseScreen extends ConsumerStatefulWidget {
  const BrowseScreen({super.key});

  @override
  ConsumerState<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends ConsumerState<BrowseScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final setsAsync = ref.watch(setsProvider);
    final selectedSetId = ref.watch(selectedSetIdProvider);
    final cardsAsync = ref.watch(setCardsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Browse Cards')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: setsAsync.when(
              data: (sets) => LayoutBuilder(
                builder: (context, constraints) => DropdownMenu<String>(
                  width: constraints.maxWidth,
                  initialSelection: selectedSetId,
                  menuHeight: MediaQuery.of(context).size.height * 0.6,
                  label: const Text('Set'),
                  inputDecorationTheme: const InputDecorationTheme(
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  dropdownMenuEntries: sets
                      .map((s) => DropdownMenuEntry(
                            value: s.setId,
                            label: '${s.setId} - ${s.setName}',
                          ))
                      .toList(),
                  onSelected: (id) {
                    ref.read(selectedSetIdProvider.notifier).state = id;
                    setState(() => _query = '');
                  },
                ),
              ),
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(
                'Could not load sets: $e',
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ),
          if (selectedSetId != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search by name or card ID...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(vertical: 8),
                  isDense: true,
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
          Expanded(
            child: selectedSetId == null
                ? const Center(child: Text('Select a set to browse cards.'))
                : cardsAsync.when(
                    data: (cards) {
                      final filtered = _query.isEmpty
                          ? cards
                          : cards
                              .where((c) =>
                                  c.name.toLowerCase().contains(_query.toLowerCase()) ||
                                  c.cardId.toLowerCase().contains(_query.toLowerCase()))
                              .toList();
                      if (filtered.isEmpty) {
                        return const Center(child: Text('No cards found.'));
                      }
                      return GridView.builder(
                        padding: const EdgeInsets.all(8),
                        cacheExtent: 1000,
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 200,
                          childAspectRatio: 421 / 600,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (context, i) => CardView(
                          card: filtered[i],
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CardDetailScreen(card: filtered[i]),
                            ),
                          ),
                        ),
                      );
                    },
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Center(
                      child: Text(
                        'Could not load cards: $e',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
