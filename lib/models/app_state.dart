import 'package:flutter/foundation.dart';

class AppState extends ChangeNotifier {
  int _counter = 0;
  int _cartCount = 0;
  bool _isFavorite = false;

  int get counter => _counter;
  int get cartCount => _cartCount;
  bool get isFavorite => _isFavorite;

  void increment() {
    _counter++;
    notifyListeners();
  }

  void decrement() {
    _counter--;
    notifyListeners();
  }

  void reset() {
    _counter = 0;
    notifyListeners();
  }

  void addToCart() {
    _cartCount++;
    notifyListeners();
  }

  void toggleFavorite() {
    _isFavorite = !_isFavorite;
    notifyListeners();
  }
}
