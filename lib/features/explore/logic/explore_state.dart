import '../data/model/explore_model.dart';
import '../data/model/product_model.dart';

abstract class ExploreState {
  final Categoriesmodel? categoriesmodel;

  ExploreState({this.categoriesmodel});
}

class ExploreInitial extends ExploreState {
  ExploreInitial() : super();
}

class ExploreLoading extends ExploreState {
  ExploreLoading({super.categoriesmodel});
}

class ExploreError extends ExploreState {
  final String message;
  ExploreError(this.message, {super.categoriesmodel});
}

class ExploreSuccess extends ExploreState {
  ExploreSuccess({required Categoriesmodel categoriesmodel})
    : super(categoriesmodel: categoriesmodel);
}

class ExploreProductSuccess extends ExploreState {
  final ProductsResponse productsResponse;

  ExploreProductSuccess({
    required this.productsResponse,
    super.categoriesmodel,
  });
}

class ExploreProductLoading extends ExploreState {
  ExploreProductLoading({super.categoriesmodel});
}

class ExploreProductError extends ExploreState {
  final String message;
  ExploreProductError(this.message, {super.categoriesmodel});
}
