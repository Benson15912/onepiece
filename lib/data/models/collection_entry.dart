import 'package:onepiece/data/models/card_model.dart';

enum CardCondition { nearMint, lightlyPlayed, moderatelyPlayed, heavilyPlayed }

class CollectionEntry {
  final String id;
  final CardModel card;
  final int quantity;
  final CardCondition condition;

  const CollectionEntry({
    required this.id,
    required this.card,
    required this.quantity,
    this.condition = CardCondition.nearMint,
  });

  CollectionEntry copyWith({int? quantity, CardCondition? condition}) {
    return CollectionEntry(
      id: id,
      card: card,
      quantity: quantity ?? this.quantity,
      condition: condition ?? this.condition,
    );
  }
}
