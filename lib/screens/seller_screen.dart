import 'package:flutter/material.dart';
import '../models/deal.dart';
import '../theme/brand.dart';
import '../widgets/deal_artwork.dart';

class SellerScreen extends StatelessWidget {
  const SellerScreen({super.key, required this.onCreateListing});
  final VoidCallback onCreateListing;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Seller studio', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: context.ink)),
                          const SizedBox(height: 6),
                          Text('Turn what you built into your next chapter.', style: TextStyle(fontSize: 14, color: context.ink.withValues(alpha:0.55))),
                        ],
                      ),
                    ),
                    Semantics(
                      label: 'Create a new listing',
                      button: true,
                      child: InkWell(
                        onTap: onCreateListing,
                        customBorder: const CircleBorder(),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(color: Brand.coral, shape: BoxShape.circle),
                          child: const Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    _SellerStat(value: '1', label: 'Live listing', color: Brand.indigo),
                    SizedBox(width: 10),
                    _SellerStat(value: '247', label: 'Views this week', color: Brand.coral),
                    SizedBox(width: 10),
                    _SellerStat(value: '3', label: 'New saves', color: Brand.mint),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: InkWell(
                  onTap: onCreateListing,
                  borderRadius: BorderRadius.circular(26),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Brand.indigo, Brand.indigo.withValues(alpha:0.76)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(26),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      children: [
                        Positioned(
                          right: -28,
                          top: -46,
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(color: Brand.coral.withValues(alpha:0.85), shape: BoxShape.circle),
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('List your next deal', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
                                  const SizedBox(height: 6),
                                  Text('A guided listing takes less than 5 minutes.', style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha:0.72))),
                                ],
                              ),
                            ),
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(color: context.surface, shape: BoxShape.circle),
                              child: Icon(Icons.north_east, color: context.ink),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),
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
                          Text('Proof Pack', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: context.ink)),
                          const Spacer(),
                          const Text('82% complete', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Brand.indigo)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: 0.82,
                          minHeight: 6,
                          backgroundColor: Brand.indigo.withValues(alpha:0.12),
                          valueColor: const AlwaysStoppedAnimation(Brand.indigo),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Connect revenue sources to unlock the verified badge and rank higher in the discovery deck.',
                        style: TextStyle(fontSize: 12, color: context.ink.withValues(alpha:0.55)),
                      ),
                      const SizedBox(height: 12),
                      const Row(
                        children: [
                          _ProofStep(title: 'Identity', isDone: true),
                          _ProofStep(title: 'Revenue', isDone: true),
                          _ProofStep(title: 'Demo', isDone: false),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Live listing', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: context.ink)),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: context.isDark ? Colors.white.withValues(alpha:0.05) : const Color(0xFFEDEDF2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 74, height: 74, child: DealArtworkView(deal: Deal.samples[0], borderRadius: 18, reduced:true)),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('LedgerLoop', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: context.ink)),
                                const SizedBox(height: 4),
                                Text('Published 12 days ago', style: TextStyle(fontSize: 12, color: context.ink.withValues(alpha:0.52))),
                                const SizedBox(height: 4),
                                const Text('Top 8% in FinTech', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Brand.mint)),
                              ],
                            ),
                          ),
                          Icon(Icons.more_horiz, color: context.ink.withValues(alpha:0.4)),
                        ],
                      ),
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

class _SellerStat extends StatelessWidget {
  const _SellerStat({required this.value, required this.label, required this.color});
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: context.surface, borderRadius: BorderRadius.circular(18)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: color)),
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: context.ink.withValues(alpha:0.52)),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProofStep extends StatelessWidget {
  const _ProofStep({required this.title, required this.isDone});
  final String title;
  final bool isDone;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Icon(
            isDone ? Icons.check_circle : Icons.circle_outlined,
            size: 14,
            color: isDone ? Brand.mint : context.ink.withValues(alpha:0.25),
          ),
          const SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: context.ink.withValues(alpha:isDone ? 0.72 : 0.4)),
          ),
        ],
      ),
    );
  }
}
