import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/error_function.dart';
import '../data/repo/item_repo.dart';
import 'item_state.dart';

class ItemCubit extends Cubit<ItemState> {
  ItemCubit(this.itemdetailsRepo) : super(ItemInitial());

  final ItemdetailsRepo itemdetailsRepo;

  Future<void> getitemdetails({required String id}) async {
    emit(ItemLoading());
    final result = await itemdetailsRepo.getitemdetails(id: id);

    result.fold(
      (error) => emit(ItemError(mapFailureToMessage(error))),
      (data) => emit(ItemSuccess(productDetailsResponse: data)),
    );
  }
}
