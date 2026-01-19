import 'package:flutter/foundation.dart';

class FavoritesService extends ChangeNotifier {
  static final FavoritesService _instance = FavoritesService._internal();

  factory FavoritesService() {
    return _instance;
  }

  FavoritesService._internal();

  final Set<String> _favoriteBrands = {};

  Set<String> get favoriteBrands => Set.unmodifiable(_favoriteBrands);

  bool isFavorite(String brandName) {
    return _favoriteBrands.contains(brandName);
  }

  void toggleFavorite(String brandName) {
    if (_favoriteBrands.contains(brandName)) {
      _favoriteBrands.remove(brandName);
    } else {
      _favoriteBrands.add(brandName);
    }
    notifyListeners();
  }
}
