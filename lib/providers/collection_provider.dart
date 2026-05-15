import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:onepiece/data/models/card_model.dart';
import 'package:onepiece/data/models/collection_entry.dart';
import 'package:onepiece/data/repositories/collection_repository.dart';
import 'package:onepiece/data/repositories/local_collection_repository.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden in ProviderScope');
});

final collectionRepositoryProvider = Provider<CollectionRepository>(
  (ref) => LocalCollectionRepository(ref.watch(sharedPreferencesProvider)),
);

class CollectionNotifier extends Notifier<List<CollectionEntry>> {
  @override
  List<CollectionEntry> build() {
    _load();
    return [];
  }

  Future<void> _load() async {
    final entries = await ref.read(collectionRepositoryProvider).getAll();
    state = entries;
  }

  // Composite key: card name + card ID distinguishes parallel variants
  String _key(CardModel card) => '${card.name}||${card.cardId}';

  Future<void> addCard(CardModel card) async {
    final key = _key(card);
    final existing = state.where((e) => e.id == key).firstOrNull;
    final CollectionEntry entry;
    if (existing != null) {
      entry = existing.copyWith(quantity: existing.quantity + 1);
      state = state.map((e) => e.id == key ? entry : e).toList();
    } else {
      entry = CollectionEntry(id: key, card: card, quantity: 1);
      state = [...state, entry];
    }
    await ref.read(collectionRepositoryProvider).upsert(entry);
  }

  Future<void> decrementCard(String entryId) async {
    final existing = state.where((e) => e.id == entryId).firstOrNull;
    if (existing == null) return;
    if (existing.quantity <= 1) {
      state = state.where((e) => e.id != entryId).toList();
      await ref.read(collectionRepositoryProvider).remove(entryId);
    } else {
      final updated = existing.copyWith(quantity: existing.quantity - 1);
      state = state.map((e) => e.id == entryId ? updated : e).toList();
      await ref.read(collectionRepositoryProvider).upsert(updated);
    }
  }
}

final collectionProvider =
    NotifierProvider<CollectionNotifier, List<CollectionEntry>>(
  CollectionNotifier.new,
);
