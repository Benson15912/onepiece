import 'package:onepiece/data/models/card_model.dart';

class DeckEntry {
  final CardModel card;
  final int quantity;

  const DeckEntry({required this.card, required this.quantity});

  DeckEntry copyWith({int? quantity}) =>
      DeckEntry(card: card, quantity: quantity ?? this.quantity);

  Map<String, dynamic> toJson() => {'card': card.toJson(), 'quantity': quantity};

  factory DeckEntry.fromJson(Map<String, dynamic> json) => DeckEntry(
        card: CardModel.fromJson(json['card'] as Map<String, dynamic>),
        quantity: json['quantity'] as int? ?? 1,
      );
}

class Deck {
  final String id;
  final String title;
  final CardModel leader;
  final List<DeckEntry> cards;

  const Deck({
    required this.id,
    required this.title,
    required this.leader,
    required this.cards,
  });

  int get totalCards => cards.fold(0, (sum, e) => sum + e.quantity);
  bool get isValid => totalCards == 50;

  Deck copyWith({String? title, CardModel? leader, List<DeckEntry>? cards}) {
    return Deck(
      id: id,
      title: title ?? this.title,
      leader: leader ?? this.leader,
      cards: cards ?? this.cards,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'leader': leader.toJson(),
        'cards': cards.map((e) => e.toJson()).toList(),
      };

  factory Deck.fromJson(Map<String, dynamic> json) => Deck(
        id: json['id'] as String,
        title: json['title'] as String,
        leader: CardModel.fromJson(json['leader'] as Map<String, dynamic>),
        cards: (json['cards'] as List? ?? [])
            .map((e) => DeckEntry.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
