import 'package:onepiece/data/models/deck.dart';

abstract class DeckRepository {
  Future<List<Deck>> getAll();
  Future<void> save(Deck deck);
  Future<void> delete(String deckId);
}
