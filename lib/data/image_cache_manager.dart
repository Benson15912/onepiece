import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class CardImageCacheManager extends CacheManager with ImageCacheManager {
  static const _key = 'cardImages';

  static final CardImageCacheManager instance = CardImageCacheManager._();

  CardImageCacheManager._()
      : super(Config(
          _key,
          maxNrOfCacheObjects: 2000,
          stalePeriod: const Duration(days: 90),
        ));
}
