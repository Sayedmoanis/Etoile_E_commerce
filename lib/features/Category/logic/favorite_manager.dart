class FavoriteManager {
  static final FavoriteManager _instance = FavoriteManager._internal();
  factory FavoriteManager() => _instance;
  FavoriteManager._internal();

  final Set<dynamic> _favoriteIds = {};

  bool isFavorite(dynamic id) => _favoriteIds.contains(id);

  void toggleFavorite(dynamic id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
  }

  List<dynamic> get favorites => _favoriteIds.toList();
}
