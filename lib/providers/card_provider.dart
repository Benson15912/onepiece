import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:onepiece/data/models/card_model.dart';
import 'package:onepiece/data/models/set_info.dart';
import 'package:onepiece/data/repositories/api_card_repository.dart';
import 'package:onepiece/data/repositories/card_repository.dart';

final cardRepositoryProvider = Provider<CardRepository>(
  (ref) => ApiCardRepository(),
);

final setsProvider = FutureProvider<List<SetInfo>>(
  (ref) => ref.watch(cardRepositoryProvider).getSets(),
);

final selectedSetIdProvider = StateProvider<String?>((ref) => null);

final setCardsProvider = FutureProvider<List<CardModel>>((ref) {
  final setId = ref.watch(selectedSetIdProvider);
  if (setId == null) return Future.value([]);
  return ref.watch(cardRepositoryProvider).getBySet(setId);
});
