import 'package:flutter/material.dart';
import '../models/deal.dart';
import '../theme/brand.dart';
import 'common.dart';
import 'deal_artwork.dart';

/// The static visual content of a card in the deck. Dragging/positioning is
/// handled by the parent (see `SwipeDeck`), matching how the Swift version
/// separated `DealCard`'s gesture from `DiscoverView`'s stack offset math.
class DealCard extends StatelessWidget {
  const DealCard({
    super.key,
    required this.deal,
    required this.onTap,
  });

  final Deal deal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${deal.name}, ${deal.tagline}, priced at ${deal.price}. '
          'Swipe right to save, swipe left to pass, swipe up to make an offer.',
      hint: 'Tap to open a quick detail view.',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: context.surface,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: context.ink.withValues(alpha:0.08)),
            boxShadow: [
              BoxShadow(
                color: context.ink.withValues(alpha:0.14),
                blurRadius: 22,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 232,
                child: DealArtworkView(deal: deal, borderRadius: 0, reduced:false),
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      deal.name,
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w800,
                                        color: context.ink,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (deal.isVerified) ...[
                                    const SizedBox(width: 8),
                                    const VerifiedBadge(),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                deal.tagline,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: context.ink.withValues(alpha:0.58),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          deal.price,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Brand.indigo,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        DealMetric(title: 'MRR', value: deal.mrr),
                        SizedBox(height: 30, child: VerticalDivider(color: context.ink.withValues(alpha:0.1))),
                        DealMetric(title: 'Growth', value: deal.growth),
                        SizedBox(height: 30, child: VerticalDivider(color: context.ink.withValues(alpha:0.1))),
                        DealMetric(title: 'Multiple', value: deal.multiple),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: Brand.indigo.withValues(alpha:0.12),
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            deal.sellerInitials,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: Brand.indigo,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'By ${deal.sellerName}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: context.ink.withValues(alpha:0.62),
                          ),
                        ),
                        const Spacer(),
                        QualityBadge(score: deal.qualityScore),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
