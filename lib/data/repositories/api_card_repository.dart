import 'dart:convert';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart' as http;
import 'package:onepiece/data/models/card_model.dart';
import 'package:onepiece/data/models/set_info.dart';
import 'package:onepiece/data/repositories/card_repository.dart';

// Caches API JSON responses separately from card images.
final _apiCache = CacheManager(Config(
  'optcgApiJson',
  maxNrOfCacheObjects: 100,
  stalePeriod: const Duration(hours: 24),
  fileService: HttpFileService(),
));

class ApiCardRepository implements CardRepository {
  static const _base = 'https://optcgapi.com/api';
  final _client = http.Client();

  @override
  Future<List<SetInfo>> getSets() async {
    final body = await _cachedGet('$_base/allSets/');
    return (jsonDecode(body) as List)
        .map((e) => SetInfo.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<CardModel>> getBySet(String setId) async {
    final body = await _cachedGet('$_base/sets/$setId/');
    return _parseCards(body);
  }

  @override
  Future<CardModel?> getById(String cardId) async {
    final body = await _cachedGet('$_base/sets/card/$cardId/');
    final list = jsonDecode(body) as List;
    return list.isEmpty
        ? null
        : CardModel.fromApi(list.first as Map<String, dynamic>);
  }

  @override
  Future<List<CardModel>> getAll() async {
    final body = await _cachedGet('$_base/allSetCards/');
    return _parseCards(body);
  }

  @override
  Future<List<CardModel>> getByColor(CardColor color) =>
      _filtered({'color': _colorName(color)});

  @override
  Future<List<CardModel>> getByType(CardType type) =>
      _filtered({'card_type': _typeName(type)});

  Future<List<CardModel>> _filtered(Map<String, String> params) async {
    final uri = Uri.parse('$_base/sets/filtered/')
        .replace(queryParameters: params)
        .toString();
    final body = await _cachedGet(uri);
    return _parseCards(body);
  }

  /// Returns the response body from cache if fresh, otherwise fetches and stores it.
  Future<String> _cachedGet(String url) async {
    final file = await _apiCache.getSingleFile(url);
    return file.readAsString();
  }

  List<CardModel> _parseCards(String body) => (jsonDecode(body) as List)
      .map((e) => CardModel.fromApi(e as Map<String, dynamic>))
      .toList();

  String _colorName(CardColor c) => switch (c) {
        CardColor.red => 'Red',
        CardColor.blue => 'Blue',
        CardColor.green => 'Green',
        CardColor.yellow => 'Yellow',
        CardColor.purple => 'Purple',
        CardColor.black => 'Black',
      };

  String _typeName(CardType t) => switch (t) {
        CardType.leader => 'Leader',
        CardType.character => 'Character',
        CardType.event => 'Event',
        CardType.stage => 'Stage',
        CardType.don => 'DON!!',
      };
}
