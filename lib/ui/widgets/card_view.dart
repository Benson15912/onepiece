import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:onepiece/data/image_cache_manager.dart';
import 'package:onepiece/data/models/card_model.dart';
import 'package:shimmer/shimmer.dart';

class CardView extends StatelessWidget {
  const CardView({super.key, required this.card, required this.onTap});

  final CardModel card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: AspectRatio(
          aspectRatio: 421 / 600,
          child: _buildImage(),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (card.imageUrl.isEmpty) return _placeholder();

    if (card.imageUrl.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: card.imageUrl,
        cacheManager: CardImageCacheManager.instance,
        fit: BoxFit.cover,
        placeholder: (_, __) => _shimmer(),
        errorWidget: (_, __, ___) => _placeholder(),
      );
    }

    return Image.asset(
      card.imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }

  Widget _shimmer() {
    return Shimmer.fromColors(
      baseColor: const Color(0xFF1A1D26),
      highlightColor: const Color(0xFF2E3248),
      child: Container(color: const Color(0xFF1A1D26)),
    );
  }

  Widget _placeholder() {
    return Container(
      color: const Color(0xFF1A1D26),
      child: Center(
        child: Text(card.name, textAlign: TextAlign.center),
      ),
    );
  }
}
