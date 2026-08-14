import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/deal.dart';
import '../models/enums.dart';
import '../state/app_state.dart';
import '../theme/brand.dart';
import '../widgets/common.dart';
import '../widgets/sheets/deal_detail_sheet.dart';
import '../widgets/sheets/filter_sheet.dart';
import '../widgets/swipe_deck.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final _deals = Deal.samples;
  DealCategory _selectedCategory = DealCategory.all;
  BudgetRange _selectedBudget = BudgetRange.all;
  int _currentIndex = 0;

  List<Deal> get _filteredDeals => _deals.where((deal) {
        final matchesCategory = _selectedCategory == DealCategory.all || deal.category == _selectedCategory;
        final matchesBudget = _selectedBudget.contains(deal.priceValue);
        return matchesCategory && matchesBudget;
      }).toList();

  void _openFilters() async {
    final result = await FilterSheet.show(
      context,
      selectedCategory: _selectedCategory,
      selectedBudget: _selectedBudget,
    );
    if (result != null) {
      setState(() {
        _selectedCategory = result.$1;
        if (_selectedBudget != result.$2) _currentIndex = 0;
        _selectedBudget = result.$2;
      });
    }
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

  void _handleSwipe(SwipeDirection direction, Deal deal) {
    final appState = context.read<AppState>();
    switch (direction) {
      case SwipeDirection.skip:
        break;
      case SwipeDirection.like:
        appState.saveDeal(deal);
        appState.showToast('Saved ${deal.name} to your watchlist');
        break;
      case SwipeDirection.superLike:
        appState.saveDeal(deal);
        appState.showToast('Priority interest sent to ${deal.name}');
        break;
    }
    Future.delayed(const Duration(milliseconds: 280), () {
      if (mounted) setState(() => _currentIndex++);
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredDeals = _filteredDeals;

    return Scaffold(
      backgroundColor: context.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context),
              _discoveryIntro(context),
              _categoryFilters(context),
              const SizedBox(height: 22),
              if (filteredDeals.isEmpty || _currentIndex >= filteredDeals.length)
                _emptyState(context)
              else
                _deck(context, filteredDeals),
              _trustStrip(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.bolt, size: 14, color: Brand.coral),
                    const SizedBox(width: 8),
                    Text(
                      'SWIPEDEAL',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1.5, color: context.ink),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Good morning, Maya',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: context.ink),
                ),
              ],
            ),
          ),
          Semantics(
            label: 'Open deal filters',
            button: true,
            child: InkWell(
              onTap: _openFilters,
              customBorder: const CircleBorder(),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: context.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: context.ink.withValues(alpha:0.08)),
                ),
                child: Stack(
                  children: [
                    Center(child: Icon(Icons.tune, color: context.ink)),
                    if (_selectedBudget != BudgetRange.all)
                      Positioned(
                        top: 2,
                        right: 2,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Brand.coral,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _discoveryIntro(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your next\nbig move.',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: context.ink, height: 1.1),
                ),
                const SizedBox(height: 8),
                Text(
                  'Swipe through verified digital assets matched to your thesis.',
                  style: TextStyle(fontSize: 14, color: context.ink.withValues(alpha:0.58)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'LIVE MARKET',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1, color: Brand.indigo),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Container(width: 8, height: 8, decoration: const BoxDecoration(color: Brand.mint, shape: BoxShape.circle)),
                  const SizedBox(width: 5),
                  Text('2,418 deals', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.ink)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _categoryFilters(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: SizedBox(
        height: 36,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            for (final category in DealCategory.values) ...[
              _categoryChip(context, category),
              const SizedBox(width: 8),
            ],
          ],
        ),
      ),
    );
  }

  Widget _categoryChip(BuildContext context, DealCategory category) {
    final isSelected = _selectedCategory == category;
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: () => setState(() {
        _selectedCategory = category;
        _currentIndex = 0;
      }),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: isSelected ? Brand.night : context.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: isSelected ? Colors.transparent : context.ink.withValues(alpha:0.08)),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(category.icon, size: 14, color: isSelected ? Colors.white : context.ink.withValues(alpha:0.68)),
            const SizedBox(width: 6),
            Text(
              category.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : context.ink.withValues(alpha:0.68),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        children: [
          Icon(Icons.verified, size: 44, color: context.ink.withValues(alpha:0.3)),
          const SizedBox(height: 12),
          Text('You\u2019re all caught up', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: context.ink)),
          const SizedBox(height: 6),
          Text(
            'New deals matching your thesis land every day.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: context.ink.withValues(alpha:0.5)),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: () => setState(() => _currentIndex = 0),
            style: ElevatedButton.styleFrom(backgroundColor: Brand.indigo, foregroundColor: Colors.white),
            child: const Text('Start over'),
          ),
        ],
      ),
    );
  }

  Widget _deck(BuildContext context, List<Deal> filteredDeals) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Icon(Icons.auto_fix_high, size: 13, color: context.ink.withValues(alpha:0.62)),
              const SizedBox(width: 6),
              Text('Curated for you', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.ink.withValues(alpha:0.62))),
              const Spacer(),
              Text(
                '${_currentIndex + 1} / ${filteredDeals.length}',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: context.ink.withValues(alpha:0.48), fontFamily: 'monospace'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SwipeDeck(
            deals: filteredDeals,
            currentIndex: _currentIndex,
            onSwipe: _handleSwipe,
            onOpenDeal: _openDeal,
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SwipeActionButton(
              icon: Icons.close,
              tint: Brand.coral,
              size: 62,
              label: 'Pass',
              onTap: () {
                final deals = _filteredDeals;
                if (_currentIndex < deals.length) _handleSwipe(SwipeDirection.skip, deals[_currentIndex]);
              },
            ),
            const SizedBox(width: 18),
            SwipeActionButton(
              icon: Icons.arrow_upward,
              tint: Brand.indigo,
              size: 54,
              label: 'Super like',
              onTap: () {
                final deals = _filteredDeals;
                if (_currentIndex < deals.length) _handleSwipe(SwipeDirection.superLike, deals[_currentIndex]);
              },
            ),
            const SizedBox(width: 18),
            SwipeActionButton(
              icon: Icons.favorite,
              tint: Brand.mint,
              size: 68,
              label: 'Save',
              onTap: () {
                final deals = _filteredDeals;
                if (_currentIndex < deals.length) _handleSwipe(SwipeDirection.like, deals[_currentIndex]);
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Tap for quick details  ·  swipe right to save  ·  swipe up to offer',
          style: TextStyle(fontSize: 12, color: context.ink.withValues(alpha:0.48)),
        ),
      ],
    );
  }

  Widget _trustStrip(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Row(
        children: [
          TrustPill(icon: Icons.verified_user, title: 'Proof-backed', color: Brand.mint),
          SizedBox(width: 12),
          TrustPill(icon: Icons.lock, title: 'NDA-ready', color: Brand.indigo),
          SizedBox(width: 12),
          TrustPill(icon: Icons.show_chart, title: 'Market-rated', color: Brand.coral),
        ],
      ),
    );
  }
}
