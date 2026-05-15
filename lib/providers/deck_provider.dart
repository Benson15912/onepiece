import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:onepiece/data/models/card_model.dart';
import 'package:onepiece/data/models/deck.dart';
import 'package:onepiece/data/repositories/deck_repository.dart';
import 'package:onepiece/data/repositories/local_deck_repository.dart';
import 'package:onepiece/providers/collection_provider.dart';

final deckRepositoryProvider = Provider<DeckRepository>(
  (ref) => LocalDeckRepository(ref.watch(sharedPreferencesProvider)),
);

class DeckNotifier extends Notifier<List<Deck>> {
  @override
  List<Deck> build() {
    _load();
    return [];
  }

  Future<void> _load() async {
    final decks = await ref.read(deckRepositoryProvider).getAll();
    state = decks;
  }

  Future<void> createDeck(String title, CardModel leader) async {
    final deck = Deck(
      id: 'deck_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      leader: leader,
      cards: [],
    );
    state = [...state, deck];
    await ref.read(deckRepositoryProvider).save(deck);
  }

  Future<void> addCardToDeck(String deckId, CardModel card) async {
    final deck = state.where((d) => d.id == deckId).firstOrNull;
    if (deck == null) return;

    final existing =
        deck.cards.where((e) => e.card.cardId == card.cardId).firstOrNull;
    final List<DeckEntry> updatedCards;

    if (existing != null && existing.quantity < 4) {
      updatedCards = deck.cards
          .map((e) => e.card.cardId == card.cardId
              ? e.copyWith(quantity: e.quantity + 1)
              : e)
          .toList();
    } else if (existing == null) {
      updatedCards = [...deck.cards, DeckEntry(card: card, quantity: 1)];
    } else {
      return;
    }

    final updated = deck.copyWith(cards: updatedCards);
    state = state.map((d) => d.id == deckId ? updated : d).toList();
    await ref.read(deckRepositoryProvider).save(updated);
  }

  Future<void> deleteDeck(String deckId) async {
    state = state.where((d) => d.id != deckId).toList();
    await ref.read(deckRepositoryProvider).delete(deckId);
  }
}

final deckListProvider = NotifierProvider<DeckNotifier, List<Deck>>(
  DeckNotifier.new,
);
