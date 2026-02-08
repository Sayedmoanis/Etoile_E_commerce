import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/error_function.dart';
import '../data/repo/explore_repo.dart';
import 'explore_state.dart';

class ExploreCubit extends Cubit<ExploreState> {
  ExploreCubit(this.exploreRepo) : super(ExploreInitial());

  final ExploreRepo exploreRepo;

  void _emitIfOpen(ExploreState state) {
    if (!isClosed) {
      emit(state);
    }
  }

  Future<void> getCategories() async {
    _emitIfOpen(ExploreLoading(categoriesmodel: state.categoriesmodel));
    final result = await exploreRepo.getCategories();

    result.fold(
      (error) => _emitIfOpen(
        ExploreError(
          mapFailureToMessage(error),
          categoriesmodel: state.categoriesmodel,
        ),
      ),
      (data) => _emitIfOpen(ExploreSuccess(categoriesmodel: data)),
    );
  }

  Future<void> getProducts({required String value}) async {
    _emitIfOpen(ExploreProductLoading(categoriesmodel: state.categoriesmodel));
    final result = await exploreRepo.getProductDetails(value: value);

    result.fold(
      (error) => _emitIfOpen(
        ExploreProductError(
          mapFailureToMessage(error),
          categoriesmodel: state.categoriesmodel,
        ),
      ),
      (data) => _emitIfOpen(
        ExploreProductSuccess(
          productsResponse: data,
          categoriesmodel: state.categoriesmodel,
        ),
      ),
    );
  }
}
