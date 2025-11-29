import 'dart:math';
import 'package:flutter/material.dart';
import '../models/quote_model.dart';
import '../data/quotes_data.dart';

class QuoteProvider extends ChangeNotifier {
  Quote? _currentQuote;
  final List<Quote> _quotesHistory = [];
  String? _selectedCategory;
  bool _isAnimating = false;

  Quote? get currentQuote => _currentQuote;
  List<Quote> get quotesHistory => List.unmodifiable(_quotesHistory);
  String? get selectedCategory => _selectedCategory;
  bool get isAnimating => _isAnimating;
  List<String> get categories => QuotesData.categories;

  QuoteProvider() {
    getRandomQuote();
  }

  void getRandomQuote() {
    _isAnimating = true;
    notifyListeners();

    final random = Random();
    final availableQuotes = _selectedCategory == null
        ? QuotesData.quotes
        : QuotesData.quotes
        .where((q) => q.category == _selectedCategory)
        .toList();

    if (availableQuotes.isEmpty) {
      _currentQuote = null;
      _isAnimating = false;
      notifyListeners();
      return;
    }

    Quote newQuote;
    do {
      newQuote = availableQuotes[random.nextInt(availableQuotes.length)];
    } while (availableQuotes.length > 1 && newQuote == _currentQuote);

    _currentQuote = newQuote;
    _addToHistory(newQuote);

    Future.delayed(const Duration(milliseconds: 100), () {
      _isAnimating = false;
      notifyListeners();
    });
  }

  void _addToHistory(Quote quote) {
    if (_quotesHistory.isEmpty || _quotesHistory.last != quote) {
      _quotesHistory.add(quote);
      if (_quotesHistory.length > 10) {
        _quotesHistory.removeAt(0);
      }
    }
  }

  void setCategory(String? category) {
    _selectedCategory = category;
    getRandomQuote();
  }

  void clearHistory() {
    _quotesHistory.clear();
    notifyListeners();
  }
}