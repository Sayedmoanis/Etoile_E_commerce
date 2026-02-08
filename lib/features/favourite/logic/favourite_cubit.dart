import 'package:bloc/bloc.dart';

import '../../../core/error/error_function.dart';
import '../data/repo/favourite_repo.dart';
import 'favourite_state.dart';

class FavouriteCubit extends Cubit<FavouriteState> {
  FavouriteCubit(this.favouriteRepo) : super(FavouriteInitial());

  final FavouriteRepo favouriteRepo;

  Future<void> getallfavourites({
    bool showLoading = true,
    bool reportError = true,
  }) async {
    if (showLoading) {
      emit(FavouriteLoading());
    }
    final result = await favouriteRepo.getFavourites();

    result.fold((error) {
      if (reportError) {
        emit(FavouriteError(mapFailureToMessage(error)));
      }
    }, (data) => emit(FavouriteSuccess(productdetailsModel: data)));
  }

  Future<void> addfavourites({required String productid}) async {
    final result = await favouriteRepo.addToFavourites(productid: productid);

    result.fold((error) => emit(FavouriteError(mapFailureToMessage(error))), (
      data,
    ) async {
      emit(FavouriteAdded(productId: productid));
      // Refresh the favorites list after adding
      await getallfavourites(showLoading: false, reportError: false);
    });
  }

  Future<void> removefavourites({required String productid}) async {
    final result = await favouriteRepo.removeFromFavourites(
      productid: productid,
    );

    result.fold((error) => emit(FavouriteError(mapFailureToMessage(error))), (
      data,
    ) async {
      emit(FavouriteRemoved(productId: productid));
      // Refresh the favorites list after removing
      await getallfavourites(showLoading: false, reportError: false);
    });
  }
}
