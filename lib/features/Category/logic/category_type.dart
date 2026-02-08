enum CategoryType { trending, mostRecent, topRated, newArrivals, bestSellers }

extension CategoryTypeExtension on CategoryType {
  String get displayName {
    switch (this) {
      case CategoryType.mostRecent:
        return 'Most Recent';
      case CategoryType.trending:
        return 'Trending';
      case CategoryType.topRated:
        return 'Top Rated';
      case CategoryType.newArrivals:
        return 'New Arrivals';
      case CategoryType.bestSellers:
        return 'Best Sellers';
    }
  }
}
