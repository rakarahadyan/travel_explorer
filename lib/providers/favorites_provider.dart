import 'package:flutter/foundation.dart';
import '../models/destination.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Destination> _favorites = [];

  List<Destination> get favorites => _favorites;

  bool isFavorite(String id) {
    return _favorites.any((dest) => dest.id == id);
  }

  void toggleFavorite(Destination destination) {
    if (isFavorite(destination.id)) {
      _favorites.removeWhere((dest) => dest.id == destination.id);
    } else {
      _favorites.add(destination);
    }
    notifyListeners();
  }

  int get favoritesCount => _favorites.length;
}