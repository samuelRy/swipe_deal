import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/deal.dart';
import '../models/enums.dart';
import '../state/app_state.dart';
import '../theme/brand.dart';
import '../widgets/common.dart';
import '../widgets/deal_artwork.dart';
import '../widgets/sheets/deal_detail_sheet.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  final _deals = Deal.samples;
  SavedSortOption _sortOption = SavedSortOption.recent;

  List<Deal> _sortedSavedDeals(Set<String> savedIds) {
    final favorites = _deals.where((d) => savedIds.contains(d.id)).toList();
    switch (_sortOption) {
      case SavedSortOption.recent:
        favorites.sort((a, b) => b.dateAdded.compareTo(a.dateAdded));
        break;
      case SavedSortOption.lowestPrice:
        favorites.sort((a, b) => a.priceValue.compareTo(b.priceValue));
        break;
      case SavedSortOption.quality:
        favorites.sort((a, b) => b.qualityScore.compareTo(a.qualityScore));
        break;
    }
    return favorites;
  }

  void _openDeal(Deal deal) {
    final appState = context.read<AppState>();
    DealDetailSheet.show(
      context,
      deal: deal,
      isSaved: appState.isSaved(deal),
      onToggleSave: () => appState.toggleSaved(deal),
      onStartOffer: () => appState.showToast('Offer workspace ready'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final savedDeals = _sortedSavedDeals(appState.savedDealIds);

    return Scaffold(
      backgroundColor: context.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _pageHeader(context, savedDeals.length),
              const SizedBox(height: 20),
              if (savedDeals.isEmpty)
                _emptyState(context)
              else
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      for (final deal in savedDeals) ...[
                        _SavedDealRow(
                          deal: deal,
                          onOpen: () => _openDeal(deal),
                          onRemove: () => appState.removeSaved(deal),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pageHeader(BuildContext context, int count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Saved deals', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: context.ink)),
                const SizedBox(height: 6),
                Text('Your shortlist, ready when you are.', style: TextStyle(fontSize: 14, color: context.ink.withValues(alpha:0.55))),
              ],
            ),
          ),
          Text('$count', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Brand.coral)),
          const SizedBox(width: 10),
          Semantics(
            label: 'Sort favorites',
            button: true,
            child: PopupMenuButton<SavedSortOption>(
              tooltip: 'Sort favorites',
              onSelected: (v) => setState(() => _sortOption = v),
              itemBuilder: (context) => [
                for (final option in SavedSortOption.values)
                  PopupMenuItem(
                    value: option,
                    child: Row(
                      children: [
                        Icon(option.icon, size: 18, color: Brand.indigo),
                        const SizedBox(width: 10),
                        Text(option.label),
                        if (option == _sortOption) ...[
                          const Spacer(),
                          const Icon(Icons.check, size: 16, color: Brand.indigo),
                        ],
                      ],
                    ),
                  ),
              ],
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: context.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: context.ink.withValues(alpha:0.08)),
                ),
                child: Icon(Icons.swap_vert, color: context.ink, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 80),
      child: Column(
        children: [
          Icon(Icons.favorite_border, size: 44, color: context.ink.withValues(alpha:0.3)),
          const SizedBox(height: 12),
          Text('Your watchlist is quiet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: context.ink)),
          const SizedBox(height: 6),
          Text(
            'Swipe right on a deal to keep it close.',
            style: TextStyle(fontSize: 13, color: context.ink.withValues(alpha:0.5)),
          ),
        ],
      ),
    );
  }
}

class _SavedDealRow extends StatelessWidget {
  const _SavedDealRow({required this.deal, required this.onOpen, required this.onRemove});
  final Deal deal;
  final VoidCallback onOpen;
  final VoidCallback onRemove;

  String _relativeTime(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inDays >= 1) return '${diff.inDays}d ago';
    if (diff.inHours >= 1) return '${diff.inHours}h ago';
    return '${diff.inMinutes}m ago';
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(deal.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onRemove(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(color: Brand.coral, borderRadius: BorderRadius.circular(22)),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: InkWell(
        onTap: onOpen,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: context.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: context.ink.withValues(alpha:0.07)),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 82,
                height: 82,
                child: DealArtworkView(deal: deal, borderRadius: 18, reduced:true),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(deal.name, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: context.ink)),
                    const SizedBox(height: 4),
                    Text(
                      deal.tagline,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: context.ink.withValues(alpha:0.55)),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      spacing: 3,
                      children: [
                        Text(deal.price, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Brand.indigo)),
                        Text('·', style: TextStyle(color: context.ink.withValues(alpha:0.25))),
                        Text(deal.proofLabel, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Brand.mint)),
                        if (deal.isVerified) ...[
                          const VerifiedBadge(compact: true),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Saved ${_relativeTime(deal.dateAdded)}',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: context.ink.withValues(alpha:0.42)),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, size: 18, color: context.ink.withValues(alpha:0.3)),
            ],
          ),
        ),
      ),
    );
  }
}
