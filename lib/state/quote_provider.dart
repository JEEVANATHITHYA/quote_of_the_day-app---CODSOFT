import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quote.dart';
import '../services/quote_service.dart';

class QuoteProvider extends ChangeNotifier {
  final List<Quote> _results = [];
  final List<Quote> _favorites = [];
  Quote? _daily;
  bool _loading = false;
  String _currentKeyword = '';

  List<Quote> get results => List.unmodifiable(_results);
  List<Quote> get favorites => List.unmodifiable(_favorites);
  Quote? get daily => _daily;
  bool get loading => _loading;
  String get currentKeyword => _currentKeyword;

  Future<void> init() async {
    await _loadFavorites();
    await loadDaily();
  }

  Future<void> loadDaily() async {
    _daily = await QuoteService.dailyRandom();
    notifyListeners();
  }

  Future<void> search(String keyword) async {
    _loading = true;
    _currentKeyword = keyword;
    _results.clear();
    notifyListeners();
    final data = await QuoteService.searchQuotes(keyword, targetCount: 50);
    _results.addAll(data);
    _loading = false;
    notifyListeners();
  }

  // ---- Favorites (persisted) ----
  Future<void> addFavorite(Quote q) async {
    if (_favorites.any((x) => x.text == q.text && x.author == q.author)) return;
    _favorites.add(q);
    await _saveFavorites();
    notifyListeners();
  }

  Future<void> removeFavorite(Quote q) async {
    _favorites.removeWhere((x) => x.text == q.text && x.author == q.author);
    await _saveFavorites();
    notifyListeners();
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = _favorites.map((q) => jsonEncode(q.toJson())).toList();
    await prefs.setStringList('favorites', list);
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('favorites') ?? [];
    _favorites
      ..clear()
      ..addAll(list.map((s) => Quote.fromJson(jsonDecode(s))));
  }
}
