import 'package:flutter/material.dart';
import '../models/deal.dart';
import '../models/enums.dart';
import '../theme/brand.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key, required this.onOpenDeal});
  final void Function(Deal deal) onOpenDeal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Brand.night,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Matches', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: Colors.white)),
                          const SizedBox(height: 6),
                          Text('Where interest becomes momentum.', style: TextStyle(fontSize: 14, color: Colors.white.withValues(alpha:0.56))),
                        ],
                      ),
                    ),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Brand.coral,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withValues(alpha:0.18), width: 5),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    const Text('NEW MATCHES', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.4, color: Brand.coral)),
                    const Spacer(),
                    Text('2 active', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white.withValues(alpha:0.45))),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              _MatchRow(
                name: 'LedgerLoop',
                initials: 'LL',
                detail: 'You both liked this deal',
                time: '8m',
                isUnread: true,
                style: DealArtStyle.ledger,
                onTap: () => onOpenDeal(Deal.samples[0]),
              ),
              _MatchRow(
                name: 'Arcade Atlas',
                initials: 'AA',
                detail: 'Founder sent a message',
                time: '1h',
                isUnread: true,
                style: DealArtStyle.arcade,
                onTap: () => onOpenDeal(Deal.samples[1]),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha:0.08),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white.withValues(alpha:0.08)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Your conversation starter', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                      const SizedBox(height: 8),
                      const Text(
                        '\u201cWhat would you build with the next 90 days?\u201d',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white),
                      ),
                      const SizedBox(height: 6),
                      Text('A thoughtful first message gets 3\u00d7 more replies.', style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha:0.56))),
                      const SizedBox(height: 10),
                      const Row(
                        children: [
                          Text('Browse conversation prompts', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Brand.coral)),
                          SizedBox(width: 6),
                          Icon(Icons.north_east, size: 14, color: Brand.coral),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 44),
                child: Text(
                  'Once you match, the NDA and data room are one tap away.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha:0.4)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MatchRow extends StatelessWidget {
  const _MatchRow({
    required this.name,
    required this.initials,
    required this.detail,
    required this.time,
    required this.isUnread,
    required this.style,
    required this.onTap,
  });

  final String name;
  final String initials;
  final String detail;
  final String time;
  final bool isUnread;
  final DealArtStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 78),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: style.colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
              ),
              alignment: Alignment.center,
              child: Text(initials, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                      if (isUnread) ...[
                        const SizedBox(width: 8),
                        Container(width: 7, height: 7, decoration: const BoxDecoration(color: Brand.coral, shape: BoxShape.circle)),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(detail, style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha:0.54))),
                ],
              ),
            ),
            Text(time, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white.withValues(alpha:0.4))),
          ],
        ),
      ),
    );
  }
}
