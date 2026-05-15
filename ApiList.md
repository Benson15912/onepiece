# OPTCG API Reference

**Base URL:** `https://optcgapi.com/api/`
GET only · No auth · JSON responses · Be mindful of request volume (community VPS)

---

## Card Object

All card endpoints return this structure (or a list of it):

| Field | Type | Notes |
|---|---|---|
| `card_set_id` | string | e.g. `OP01-001` |
| `card_name` | string | Includes variant label, e.g. `Roronoa Zoro (001) (Parallel)` |
| `card_type` | string | `Leader`, `Character`, `Event`, `Stage`, `DON!!` |
| `card_color` | string | `Red`, `Blue`, `Green`, `Purple`, `Black`, `Yellow` |
| `rarity` | string | `C`, `UC`, `R`, `SR`, `L`, `DON!!` |
| `card_cost` | string | Number or `"NULL"` |
| `card_power` | string | Number or `"NULL"` |
| `life` | string | Number or `"NULL"` — Leaders only |
| `counter_amount` | number | e.g. `1000`, `0` |
| `attribute` | string | `Slash`, `Strike`, `Special`, `Wisdom`, `Ranged`, or `"NULL"` |
| `sub_types` | string | Space-separated factions, e.g. `"Straw Hat Crew Supernovas"` |
| `card_text` | string | Card effect text, or `"NULL"` |
| `set_id` | string | e.g. `OP-01`, `ST-01` |
| `set_name` | string | e.g. `"Romance Dawn"` |
| `card_image_id` | string | e.g. `OP01-001`, `OP01-001_p1` for parallels |
| `card_image` | string | Full image URL — `https://www.optcgapi.com/media/static/Card_Images/{card_image_id}.jpg` |
| `inventory_price` | number | Current listed price |
| `market_price` | number | Current market price |
| `date_scraped` | string | ISO date of last price update |

> `"NULL"` (string) and `null` (JSON null) are both used for empty values — handle both when parsing.

The `/twoweeks/` endpoints append 13 days of price history:
`Day1_Inventory_Price` … `Day13_Inventory_Price`, `Day1_Market_Price` … `Day13_Market_Price`

---

## Endpoints

### Sets

| Method | Endpoint | Description |
|---|---|---|
| GET | `/allSets/` | All sets — returns `[{ set_name, set_id }]` |
| GET | `/allSetCards/` | Every card across all sets |
| GET | `/sets/{set_id}/` | All cards in a set, e.g. `/sets/OP01/` |
| GET | `/sets/card/{card_id}/` | Card(s) by ID — may return multiple (variants/parallels), e.g. `/sets/card/OP01-001/` |
| GET | `/sets/filtered/` | Filtered cards — see [Filter Parameters](#filter-parameters) |
| GET | `/sets/card/twoweeks/{card_id}/` | Card + 13-day price history |

### Starter Decks

| Method | Endpoint | Description |
|---|---|---|
| GET | `/allDecks/` | All starter decks — returns `[{ structure_deck_name, structure_deck_id }]` |
| GET | `/allSTCards/` | Every card across all starter decks |
| GET | `/decks/{st_id}/` | All cards in a deck, e.g. `/decks/ST01/` |
| GET | `/decks/card/{card_id}/` | Card(s) by ID, e.g. `/decks/card/ST01-001/` |
| GET | `/decks/filtered/` | Filtered cards — see [Filter Parameters](#filter-parameters) |
| GET | `/decks/card/twoweeks/{card_id}/` | Card + 13-day price history |

### Promos

| Method | Endpoint | Description |
|---|---|---|
| GET | `/allPromoCards/` | All promo cards |
| GET | `/promos/card/` | Specific promo card |
| GET | `/promos/filtered/` | Filtered promo cards |
| GET | `/promos/card/twoweeks/` | Promo card + 13-day price history |

### DON!!

| Method | Endpoint | Description |
|---|---|---|
| GET | `/allDonCards/` | All DON!! cards |
| GET | `/don/filtered/` | Filtered DON!! cards |

DON!! cards have a reduced field set: `card_name`, `card_text`, `card_type`, `rarity`, `don_id`, `card_image_id`, `card_image`, `optcg_don_name`, `inventory_price`, `market_price`, `date_scraped`.

---

## Filter Parameters

Used with `/sets/filtered/`, `/decks/filtered/`, `/promos/filtered/`, `/don/filtered/`:

| Parameter | Example |
|---|---|
| `card_name` | `?card_name=Zoro` |
| `color` | `?color=Red` |
| `set_id` | `?set_id=OP-01` |
| `set_name` | `?set_name=Romance Dawn` |
| `rarity` | `?rarity=SR` |
| `card_type` | `?card_type=Leader` |
| `card_cost` | `?card_cost=3` |
| `card_power` | `?card_power=5000` |
| `attribute` | `?attribute=Slash` |
| `card_image_id` | `?card_image_id=OP01-001` |

Combine with `&`: `/sets/filtered/?color=Red&card_type=Leader`

---

## Dart Usage

Add to `pubspec.yaml`:
```yaml
dependencies:
  http: ^1.2.0
```

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

const _base = 'https://optcgapi.com/api';

Future<List<dynamic>> fetchSet(String setId) async {
  final res = await http.get(Uri.parse('$_base/sets/$setId/'));
  if (res.statusCode != 200) throw Exception('HTTP ${res.statusCode}');
  return jsonDecode(res.body) as List;
}

Future<List<dynamic>> fetchCard(String cardId) async {
  final res = await http.get(Uri.parse('$_base/sets/card/$cardId/'));
  if (res.statusCode != 200) throw Exception('HTTP ${res.statusCode}');
  return jsonDecode(res.body) as List;
}

Future<List<dynamic>> fetchFiltered(Map<String, String> filters) async {
  final uri = Uri.parse('$_base/sets/filtered/').replace(queryParameters: filters);
  final res = await http.get(uri);
  if (res.statusCode != 200) throw Exception('HTTP ${res.statusCode}');
  return jsonDecode(res.body) as List;
}
```
