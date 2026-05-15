import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:onepiece/data/image_cache_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:onepiece/data/models/card_model.dart';
import 'package:onepiece/providers/collection_provider.dart';

class CardDetailScreen extends ConsumerWidget {
  const CardDetailScreen({super.key, required this.card});

  final CardModel card;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final collection = ref.watch(collectionProvider);
    final entry = collection
        .where((e) => e.card.cardId == card.cardId)
        .firstOrNull;
    final textTheme = Theme.of(context).textTheme;

    final cardImage = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 421),
        child: AspectRatio(aspectRatio: 421 / 600, child: _buildImage()),
      ),
    );

    final cardInfo = Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            card.name,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _InfoChip(card.cardId),
              ...card.colors.map((c) => _ColorChip(c)),
              _InfoChip(_typeName(card.type)),
              _InfoChip(_rarityName(card.rarity)),
              if (card.altArt) _InfoChip('Alt Art'),
              if (card.price != null)
                _InfoChip(
                  'Price: \$${card.price!.toStringAsFixed(2)}',
                  filled: true,
                ),
            ],
          ),
          const SizedBox(height: 20),
          _StatsRow(card),
          if (card.faction != null) ...[
            const SizedBox(height: 16),
            _LabelValue('Type', card.faction!),
          ],
          const SizedBox(height: 16),
          _LabelValue('Card Set', card.set),
          if (card.text != null) ...[
            const Divider(height: 28),
            Text(
              'Effect',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(card.text!, style: textTheme.bodyMedium),
          ],
          const SizedBox(height: 20),
          Row(
            children: [
              Text(
                'In collection: ${entry?.quantity ?? 0}',
                style: textTheme.titleMedium,
              ),
              const Spacer(),
              if (entry != null)
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () => ref
                      .read(collectionProvider.notifier)
                      .decrementCard(entry.id),
                ),
              IconButton(
                icon: const Icon(Icons.add_circle_outline),
                onPressed: () =>
                    ref.read(collectionProvider.notifier).addCard(card),
              ),
            ],
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(card.name)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 600) {
            return SingleChildScrollView(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: constraints.maxWidth * 0.4, child: cardImage),
                  Expanded(child: cardInfo),
                ],
              ),
            );
          }
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [cardImage, cardInfo],
            ),
          );
        },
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
        placeholder: (_, __) => _placeholder(),
        errorWidget: (_, __, ___) => _placeholder(),
      );
    }
    return Image.asset(
      card.imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }

  Widget _placeholder() => Container(
    color: Colors.grey.shade800,
    child: Center(child: Text(card.name, textAlign: TextAlign.center)),
  );

  String _typeName(CardType t) => switch (t) {
    CardType.leader => 'Leader',
    CardType.character => 'Character',
    CardType.event => 'Event',
    CardType.stage => 'Stage',
    CardType.don => 'DON!!',
  };

  String _rarityName(CardRarity r) => switch (r) {
    CardRarity.common => 'C',
    CardRarity.uncommon => 'UC',
    CardRarity.rare => 'R',
    CardRarity.superRare => 'SR',
    CardRarity.secretRare => 'SEC',
    CardRarity.special => 'SP',
    CardRarity.treasureRare => 'TR',
    CardRarity.promo => 'P',
  };
}

class _StatsRow extends StatelessWidget {
  const _StatsRow(this.card);

  final CardModel card;

  @override
  Widget build(BuildContext context) {
    final stats = <(String, String)>[
      if (card.cost != null) ('Cost', '${card.cost}'),
      if (card.power != null) ('Power', '${card.power}'),
      if (card.life != null) ('Life', '${card.life}'),
    ];
    if (stats.isEmpty) return const SizedBox.shrink();

    return IntrinsicHeight(
      child: Row(
        children: [
          for (int i = 0; i < stats.length; i++) ...[
            if (i > 0) const VerticalDivider(width: 24),
            Expanded(child: _LabelValue(stats[i].$1, stats[i].$2)),
          ],
        ],
      ),
    );
  }
}

class _LabelValue extends StatelessWidget {
  const _LabelValue(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(value, style: textTheme.bodyLarge),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip(this.label, {this.filled = false});

  final String label;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: filled ? scheme.primary : Colors.transparent,
        border: filled ? null : Border.all(color: scheme.outline),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: filled ? scheme.onPrimary : scheme.onSurface,
        ),
      ),
    );
  }
}

class _ColorChip extends StatelessWidget {
  const _ColorChip(this.color);

  final CardColor color;

  static const _colors = {
    CardColor.red: Color(0xFFE53935),
    CardColor.blue: Color(0xFF1E88E5),
    CardColor.green: Color(0xFF43A047),
    CardColor.yellow: Color(0xFFFDD835),
    CardColor.purple: Color(0xFF8E24AA),
    CardColor.black: Color(0xFF546E7A),
  };

  static const _labels = {
    CardColor.red: 'Red',
    CardColor.blue: 'Blue',
    CardColor.green: 'Green',
    CardColor.yellow: 'Yellow',
    CardColor.purple: 'Purple',
    CardColor.black: 'Black',
  };

  @override
  Widget build(BuildContext context) {
    final bg = _colors[color] ?? Colors.grey;
    final onDark = bg.computeLuminance() < 0.4;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        _labels[color] ?? color.name,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: onDark ? Colors.white : Colors.black87,
        ),
      ),
    );
  }
}
