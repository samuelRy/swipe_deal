import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../theme/brand.dart';
import '../widgets/common.dart';
import '../widgets/sheets/new_listing_sheet.dart';
import 'dashboard_screen.dart';
import 'discover_screen.dart';
import 'matches_screen.dart';
import 'saved_screen.dart';
import 'seller_screen.dart';
import 'sheets_helpers.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _tabIndex = 0;

  Widget _buildGlassNavBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32), // full pill shape
      child: BackdropFilter(
        filter:
            ImageFilter.blur(sigmaX: 20, sigmaY: 20), // the actual glass blur
        child: Container(
          decoration: BoxDecoration(
            color:
                Colors.white.withValues(alpha: 0.1), // translucent glass fill
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.6),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          height: 96,
          child: Theme(
            data: Theme.of(context).copyWith(
              navigationBarTheme: NavigationBarThemeData(
                height: 96,
                backgroundColor: Colors.transparent,
                indicatorColor: Brand.indigo.withValues(alpha: 0.15),
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                labelTextStyle: WidgetStateProperty.resolveWith((states) {
                  final selected = states.contains(WidgetState.selected);
                  return TextStyle(
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    color: selected ? Brand.indigo : Colors.grey.shade600,
                  );
                }),
              ),
            ),
            child: NavigationBar(
              selectedIndex: _tabIndex,
              onDestinationSelected: (i) => setState(() => _tabIndex = i),
              backgroundColor: Colors.transparent,
              indicatorColor: Brand.indigo.withValues(alpha: 0.15),
              destinations: const [
                NavigationDestination(
                    icon: Icon(Icons.auto_awesome_outlined),
                    selectedIcon: Icon(Icons.auto_awesome),
                    label: 'Discover'),
                NavigationDestination(
                    icon: Icon(Icons.favorite_border),
                    selectedIcon: Icon(Icons.favorite),
                    label: 'Saved'),
                NavigationDestination(
                    icon: Icon(Icons.chat_bubble_outline),
                    selectedIcon: Icon(Icons.chat_bubble),
                    label: 'Matches'),
                NavigationDestination(
                    icon: Icon(Icons.add_circle_outline),
                    selectedIcon: Icon(Icons.add_circle),
                    label: 'Sell'),
                NavigationDestination(
                    icon: Icon(Icons.bar_chart_outlined),
                    selectedIcon: Icon(Icons.bar_chart),
                    label: 'Dashboard'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    final screens = [
      const DiscoverScreen(),
      const SavedScreen(),
      MatchesScreen(onOpenDeal: (deal) => openDealDetail(context, deal)),
      SellerScreen(onCreateListing: () => NewListingSheet.show(context)),
      const DashboardScreen(),
    ];

    return Stack(
      children: [
        Scaffold(
          extendBody: true,
          body: Stack(
            children: [
              IndexedStack(index: _tabIndex, children: screens),
              Positioned(
                left: 16,
                right: 16,
                bottom: 32,
                child: _buildGlassNavBar(),
              ),
            ],
          ),
        ),
        if (appState.toastMessage != null)
          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: ToastBanner(
                  key: ValueKey(appState.toastMessage),
                  message: appState.toastMessage!,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
