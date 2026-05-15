import 'dart:convert';

import 'package:onepiece/data/models/deck.dart';
import 'package:onepiece/data/repositories/deck_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalDeckRepository implements DeckRepository {
  LocalDeckRepository(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'decks';

  @override
  Future<List<Deck>> getAll() async {
    final raw = _prefs.getString(_key);
    if (raw == null) return [];
    return (jsonDecode(raw) as List)
        .map((e) => Deck.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> save(Deck deck) async {
    final decks = await getAll();
    final index = decks.indexWhere((d) => d.id == deck.id);
    if (index >= 0) {
      decks[index] = deck;
    } else {
      decks.add(deck);
    }
    await _persist(decks);
  }

  @override
  Future<void> delete(String deckId) async {
    final decks = await getAll();
    decks.removeWhere((d) => d.id == deckId);
    await _persist(decks);
  }

  Future<void> _persist(List<Deck> decks) async {
    await _prefs.setString(_key, jsonEncode(decks.map((d) => d.toJson()).toList()));
  }
}
