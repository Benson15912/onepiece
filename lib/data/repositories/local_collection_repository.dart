import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:onepiece/data/models/card_model.dart';
import 'package:onepiece/data/models/collection_entry.dart';
import 'package:onepiece/data/repositories/collection_repository.dart';

class LocalCollectionRepository implements CollectionRepository {
  LocalCollectionRepository(this._prefs);

  final SharedPreferences _prefs;
  static const _storageKey = 'collection';

  @override
  Future<List<CollectionEntry>> getAll() async {
    final raw = _prefs.getString(_storageKey);
    if (raw == null) return [];
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return map.entries.map((entry) {
      final v = entry.value as Map<String, dynamic>;
      return CollectionEntry(
        id: entry.key,
        card: CardModel.fromJson(v['card'] as Map<String, dynamic>),
        quantity: v['quantity'] as int,
        condition: CardCondition.values.firstWhere(
          (c) => c.name == v['condition'],
          orElse: () => CardCondition.nearMint,
        ),
      );
    }).toList();
  }

  @override
  Future<void> upsert(CollectionEntry entry) async {
    final map = _readMap();
    map[entry.id] = {
      'quantity': entry.quantity,
      'condition': entry.condition.name,
      'card': entry.card.toJson(),
    };
    await _prefs.setString(_storageKey, jsonEncode(map));
  }

  @override
  Future<void> remove(String entryId) async {
    final map = _readMap();
    map.remove(entryId);
    await _prefs.setString(_storageKey, jsonEncode(map));
  }

  Map<String, dynamic> _readMap() {
    final raw = _prefs.getString(_storageKey);
    return raw != null ? jsonDecode(raw) as Map<String, dynamic> : {};
  }
}
