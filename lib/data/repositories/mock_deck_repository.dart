import 'package:onepiece/data/mock/mock_data.dart';
import 'package:onepiece/data/models/deck.dart';
import 'package:onepiece/data/repositories/deck_repository.dart';

class MockDeckRepository implements DeckRepository {
  final List<Deck> _decks = List.from(mockDecks);

  @override
  Future<List<Deck>> getAll() async => List.unmodifiable(_decks);

  @override
  Future<void> save(Deck deck) async {
    final index = _decks.indexWhere((d) => d.id == deck.id);
    if (index >= 0) {
      _decks[index] = deck;
    } else {
      _decks.add(deck);
    }
  }

  @override
  Future<void> delete(String deckId) async =>
      _decks.removeWhere((d) => d.id == deckId);
}
