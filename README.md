# SwipeDeal — Flutter port

A Flutter recreation of the SwiftUI `ContentView.swift` app: swipe-to-discover
marketplace for buying/selling small digital businesses.

## Run it

```bash
flutter create . --platforms=ios,android   # only if you want native runner shells
flutter pub get
flutter run
```

(This project doesn't include the native `ios/`/`android/` runner folders —
run `flutter create .` once inside this directory first to generate them, or
drop `lib/` and `pubspec.yaml` into your own Flutter project.)

## Structure

```
lib/
  main.dart                  – app entry, theme + Provider setup
  models/
    deal.dart                – Deal model + sample data (was `Deal` struct)
    enums.dart                – DealCategory, BudgetRange, ListingType, etc.
  state/
    app_state.dart            – ChangeNotifier: saved deals, dark mode, toast
                                 (replaces @State/@AppStorage + FavoriteStore)
  theme/
    brand.dart                 – colors + ThemeData (was `Brand` enum)
  screens/
    root_shell.dart            – bottom nav + IndexedStack (was TabView)
    discover_screen.dart       – swipe deck tab
    saved_screen.dart          – watchlist tab
    matches_screen.dart        – matches inbox tab
    seller_screen.dart         – seller studio tab
    dashboard_screen.dart      – stats/dashboard tab
  widgets/
    deal_card.dart             – static card visuals
    swipe_deck.dart            – drag gesture + rotation + stack animation
    deal_artwork.dart          – gradient artwork panel
    common.dart                – badges, pills, swipe buttons, toast
    sheets/
      deal_detail_sheet.dart
      filter_sheet.dart
      new_listing_sheet.dart
```

## Key mapping notes

- **State management**: SwiftUI's scattered `@State`/`@Binding` props are
  consolidated into one `AppState` (`ChangeNotifier` + `provider`), read via
  `context.watch<AppState>()` / `context.read<AppState>()`.
- **Persistence**: `@AppStorage` / `UserDefaults` → `shared_preferences`.
- **Tabs**: `TabView` → `NavigationBar` + `IndexedStack` (keeps each tab's
  scroll position/state alive when switching).
- **Sheets**: `.sheet()` → `showModalBottomSheet(isScrollControlled: true)`.
- **Swipe deck**: `DragGesture` + `withAnimation(.spring)` → a custom
  `SwipeDeck` widget using `GestureDetector.onPanUpdate/onPanEnd` and an
  `AnimationController`-driven `Tween<Offset>` for the spring-back/exit.
- **SF Symbols** → Material `Icons.*` (closest visual equivalents chosen).
- **Fonts**: the rounded/black system font look uses `google_fonts`
  (Plus Jakarta Sans). Swap the font in `theme/brand.dart` if you'd prefer
  something else.
- **Share sheet**: `ShareLink` → `share_plus`.

## Known simplifications

- The `ProfileView` from the Swift file wasn't wired into a tab in the
  original `ContentView` (it was defined but unused), so it wasn't ported —
  happy to add it as a 6th tab or an account screen if useful.
- Swipe-to-delete on saved rows uses `Dismissible` instead of iOS's
  `.swipeActions`.
