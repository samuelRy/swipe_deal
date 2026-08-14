import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/deal.dart';

/// Central app state. Mirrors what SwiftUI's `ContentView` held in
/// `@State`/`@AppStorage` plus the standalone `FavoriteStore`, but lifted
/// into one notifier so every screen/tab can read and mutate it without
/// prop-drilling bindings the way the SwiftUI views did.
class AppState extends ChangeNotifier {
  static const _favoritesKey = 'swipedeal.favoriteDealIDs';
  static const _darkModeKey = 'swipedeal.darkModeEnabled';

  Set<String> _savedDealIds = {};
  bool _isDarkModeEnabled = false;
  String? _toastMessage;
  int _toastToken = 0;
  Timer? _toastTimer;

  Set<String> get savedDealIds => _savedDealIds;
  bool get isDarkModeEnabled => _isDarkModeEnabled;
  String? get toastMessage => _toastMessage;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _savedDealIds = (prefs.getStringList(_favoritesKey) ?? []).toSet();
    _isDarkModeEnabled = prefs.getBool(_darkModeKey) ?? false;
    notifyListeners();
  }

  Future<void> _persistFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final sorted = _savedDealIds.toList()..sort();
    await prefs.setStringList(_favoritesKey, sorted);
  }

  bool isSaved(Deal deal) => _savedDealIds.contains(deal.id);

  void toggleSaved(Deal deal) {
    if (_savedDealIds.contains(deal.id)) {
      _savedDealIds.remove(deal.id);
      showToast('Removed from your watchlist');
    } else {
      _savedDealIds.add(deal.id);
      showToast('Saved to your watchlist');
    }
    _persistFavorites();
    notifyListeners();
  }

  void removeSaved(Deal deal) {
    _savedDealIds.remove(deal.id);
    _persistFavorites();
    notifyListeners();
  }

  void saveDeal(Deal deal) {
    _savedDealIds.add(deal.id);
    _persistFavorites();
    notifyListeners();
  }

  Future<void> setDarkMode(bool value) async {
    _isDarkModeEnabled = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, value);
  }

  void showToast(String message) {
    _toastToken++;
    final token = _toastToken;
    _toastMessage = message;
    notifyListeners();
    _toastTimer?.cancel();
    _toastTimer = Timer(const Duration(seconds: 2), () {
      if (token == _toastToken) {
        _toastMessage = null;
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _toastTimer?.cancel();
    super.dispose();
  }
}
