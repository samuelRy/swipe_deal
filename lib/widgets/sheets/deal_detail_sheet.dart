import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../../models/deal.dart';
import '../../theme/brand.dart';
import '../common.dart';
import '../deal_artwork.dart';

class DealDetailSheet extends StatelessWidget {
  const DealDetailSheet({
    super.key,
    required this.deal,
    required this.isSaved,
    required this.onToggleSave,
    required this.onStartOffer,
  });

  final Deal deal;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onStartOffer;

  static Future<void> show(
    BuildContext context, {
    required Deal deal,
    required bool isSaved,
    required VoidCallback onToggleSave,
    required VoidCallback onStartOffer,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) => DealDetailSheet(
          deal: deal,
          isSaved: isSaved,
          onToggleSave: onToggleSave,
          onStartOffer: onStartOffer,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.canvas,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          AppBar(
            backgroundColor: context.canvas,
            elevation: 0,
            automaticallyImplyLeading: false,
            title: const Text('Deal details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.ios_share),
                tooltip: 'Share ${deal.name}',
                onPressed: () => Share.share(deal.shareText),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                tooltip: 'Close',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SizedBox(height: 220, child: DealArtworkView(deal: deal, reduced:false)),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              deal.category.label,
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Brand.indigo),
                            ),
                            if (deal.isVerified) ...[
                              const SizedBox(width: 8),
                              const VerifiedBadge(),
                            ],
                            const Spacer(),
                            QualityBadge(score: deal.qualityScore),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          deal.name,
                          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: context.ink),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          deal.tagline,
                          style: TextStyle(fontSize: 18, color: context.ink.withValues(alpha:0.6)),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'A focused ${deal.sector.toLowerCase()} asset with room for its next operator '
                          'to scale distribution and unlock its second chapter.',
                          style: TextStyle(fontSize: 15, color: context.ink.withValues(alpha:0.72), height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: context.isDark ? Colors.white.withValues(alpha:0.06) : const Color(0xFFF1F1F4),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Row(
                        children: [
                          DealMetric(title: 'Asking', value: deal.price),
                          DealMetric(title: 'MRR', value: deal.mrr),
                          DealMetric(title: 'Growth', value: deal.growth),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: context.surface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: context.ink.withValues(alpha:0.07)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.verified_user, size: 18, color: Brand.mint),
                              const SizedBox(width: 8),
                              Text(
                                'Proof Pack',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: context.ink),
                              ),
                              const Spacer(),
                              Text(
                                deal.proofLabel,
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Brand.mint),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          const _ProofDetailRow(
                            icon: Icons.check_circle,
                            title: 'Revenue source',
                            detail: 'Read-only connection verified',
                            color: Brand.mint,
                          ),
                          const SizedBox(height: 12),
                          const _ProofDetailRow(
                            icon: Icons.play_circle_fill,
                            title: 'Founder demo',
                            detail: '2 min walkthrough available',
                            color: Brand.indigo,
                          ),
                          const SizedBox(height: 12),
                          const _ProofDetailRow(
                            icon: Icons.description,
                            title: 'Legal pack',
                            detail: 'NDA ready after match',
                            color: Brand.coral,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Why it matches you',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: context.ink),
                        ),
                        const SizedBox(height: 12),
                        const Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _MatchReason(text: 'Within budget'),
                            _MatchReason(text: 'FinTech focus'),
                            _MatchReason(text: 'Verified MRR'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              decoration: BoxDecoration(
                color: context.surface,
                border: Border(top: BorderSide(color: context.ink.withValues(alpha:0.08))),
              ),
              child: Row(
                children: [
                  Semantics(
                    label: isSaved ? 'Remove from watchlist' : 'Save to watchlist',
                    button: true,
                    child: InkWell(
                      onTap: onToggleSave,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: context.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: context.ink.withValues(alpha:0.1)),
                        ),
                        child: Icon(
                          isSaved ? Icons.favorite : Icons.favorite_border,
                          color: isSaved ? Brand.coral : context.ink,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 54,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          onStartOffer();
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Brand.indigo,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        icon: const Icon(Icons.north_east),
                        label: const Text('Start an offer', style: TextStyle(fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProofDetailRow extends StatelessWidget {
  const _ProofDetailRow({required this.icon, required this.title, required this.detail, required this.color});
  final IconData icon;
  final String title;
  final String detail;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.ink)),
              const SizedBox(height: 2),
              Text(detail, style: TextStyle(fontSize: 12, color: context.ink.withValues(alpha:0.5))),
            ],
          ),
        ),
      ],
    );
  }
}

class _MatchReason extends StatelessWidget {
  const _MatchReason({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Brand.indigo.withValues(alpha:0.09),
        borderRadius: BorderRadius.circular(999),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Brand.indigo),
      ),
    );
  }
}
