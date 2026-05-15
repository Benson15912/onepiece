import 'package:onepiece/data/mock/mock_data.dart';
import 'package:onepiece/data/models/card_model.dart';
import 'package:onepiece/data/models/set_info.dart';
import 'package:onepiece/data/repositories/card_repository.dart';

class MockCardRepository implements CardRepository {
  @override
  Future<List<SetInfo>> getSets() async => const [
        SetInfo(setId: 'OP-01', setName: 'Romance Dawn'),
        SetInfo(setId: 'OP-08', setName: 'Two Legends'),
      ];

  @override
  Future<List<CardModel>> getAll() async => mockCards;

  @override
  Future<CardModel?> getById(String cardId) async =>
      mockCards.where((c) => c.cardId == cardId).firstOrNull;

  @override
  Future<List<CardModel>> getBySet(String setId) async {
    final normalized = setId.replaceAll('-', '');
    return mockCards.where((c) => c.set == normalized).toList();
  }

  @override
  Future<List<CardModel>> getByColor(CardColor color) async =>
      mockCards.where((c) => c.colors.contains(color)).toList();

  @override
  Future<List<CardModel>> getByType(CardType type) async =>
      mockCards.where((c) => c.type == type).toList();
}
