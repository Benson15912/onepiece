import 'package:onepiece/data/models/card_model.dart';
import 'package:onepiece/data/models/set_info.dart';

abstract class CardRepository {
  Future<List<SetInfo>> getSets();
  Future<List<CardModel>> getAll();
  Future<CardModel?> getById(String cardId);
  Future<List<CardModel>> getBySet(String setId);
  Future<List<CardModel>> getByColor(CardColor color);
  Future<List<CardModel>> getByType(CardType type);
}
