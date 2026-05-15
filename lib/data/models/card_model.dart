enum CardType { leader, character, event, stage, don }

enum CardRarity { common, uncommon, rare, superRare, secretRare, special, treasureRare, promo }

enum CardColor { red, green, blue, purple, black, yellow }

enum CardVersion { en, jp }

class CardModel {
  final String productId;
  final String cardId;
  final CardType type;
  final CardRarity rarity;
  final List<CardColor> colors;
  final String set;
  final String imageUrl;
  final double? price;
  final CardVersion version;
  final int? cost;
  final String name;
  final int? power;
  final String? faction;
  final String? text;
  final bool altArt;
  final int? life;

  const CardModel({
    required this.productId,
    required this.cardId,
    required this.type,
    required this.rarity,
    required this.colors,
    required this.set,
    required this.imageUrl,
    this.price,
    required this.version,
    this.cost,
    required this.name,
    this.power,
    this.faction,
    this.text,
    this.altArt = false,
    this.life,
  });

  /// Parses a raw card object from the OPTCG API response.
  factory CardModel.fromApi(Map<String, dynamic> json) {
    final imageId = json['card_image_id']?.toString();
    return CardModel(
      productId: imageId ?? json['card_set_id']?.toString() ?? '',
      cardId: json['card_set_id']?.toString() ?? '',
      name: json['card_name']?.toString() ?? '',
      type: _parseType(json['card_type']),
      rarity: _parseRarity(json['rarity']),
      colors: [_parseColor(json['card_color'])],
      set: (json['set_id']?.toString() ?? '').replaceAll('-', ''),
      imageUrl: json['card_image']?.toString() ?? '',
      price: (json['market_price'] as num?)?.toDouble(),
      version: CardVersion.en,
      cost: _parseInt(json['card_cost']),
      power: _parseInt(json['card_power']),
      life: _parseInt(json['life']),
      faction: _parseString(json['sub_types']),
      text: _parseString(json['card_text']),
      altArt: imageId?.contains('_p') ?? false,
    );
  }

  /// Parses a CardModel from our own [toJson] storage format.
  factory CardModel.fromJson(Map<String, dynamic> json) {
    T findEnum<T extends Enum>(List<T> values, String? name, T fallback) =>
        values.firstWhere((e) => e.name == name, orElse: () => fallback);

    return CardModel(
      productId: json['productId']?.toString() ?? '',
      cardId: json['cardId']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      type: findEnum(CardType.values, json['type'], CardType.character),
      rarity: findEnum(CardRarity.values, json['rarity'], CardRarity.common),
      colors: (json['colors'] as List? ?? [])
          .map((c) => findEnum(CardColor.values, c?.toString(), CardColor.red))
          .toList(),
      set: json['set']?.toString() ?? '',
      imageUrl: json['imageUrl']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble(),
      version: findEnum(CardVersion.values, json['version'], CardVersion.en),
      cost: json['cost'] as int?,
      power: json['power'] as int?,
      life: json['life'] as int?,
      faction: json['faction']?.toString(),
      text: json['text']?.toString(),
      altArt: json['altArt'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'cardId': cardId,
        'name': name,
        'type': type.name,
        'rarity': rarity.name,
        'colors': colors.map((c) => c.name).toList(),
        'set': set,
        'imageUrl': imageUrl,
        'price': price,
        'version': version.name,
        'cost': cost,
        'power': power,
        'life': life,
        'faction': faction,
        'text': text,
        'altArt': altArt,
      };

  static int? _parseInt(dynamic v) {
    if (v == null || v == 'NULL') return null;
    return int.tryParse(v.toString());
  }

  static String? _parseString(dynamic v) {
    if (v == null || v == 'NULL') return null;
    final s = v.toString().trim();
    return s.isEmpty ? null : s;
  }

  static CardType _parseType(dynamic v) => switch (v?.toString()) {
        'Leader' => CardType.leader,
        'Character' => CardType.character,
        'Event' => CardType.event,
        'Stage' => CardType.stage,
        'DON!!' => CardType.don,
        _ => CardType.character,
      };

  static CardRarity _parseRarity(dynamic v) => switch (v?.toString()) {
        'C' => CardRarity.common,
        'UC' => CardRarity.uncommon,
        'R' => CardRarity.rare,
        'SR' => CardRarity.superRare,
        'SEC' => CardRarity.secretRare,
        'SP' => CardRarity.special,
        'TR' => CardRarity.treasureRare,
        'P' || 'L' || 'DON!!' => CardRarity.promo,
        _ => CardRarity.common,
      };

  static CardColor _parseColor(dynamic v) => switch (v?.toString()) {
        'Red' => CardColor.red,
        'Blue' => CardColor.blue,
        'Green' => CardColor.green,
        'Purple' => CardColor.purple,
        'Black' => CardColor.black,
        'Yellow' => CardColor.yellow,
        _ => CardColor.red,
      };
}
