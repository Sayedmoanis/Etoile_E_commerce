import 'package:ecommerce/features/Category/data/repo/category_repo.dart';
import 'package:ecommerce/features/Category/logic/category_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/error_function.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit(this.categoryRepo) : super(CategoryInitial());

  final CategoryRepo categoryRepo;

  Future<void> gettrending() async {
    emit(CategoryLoading());
    final result = await categoryRepo.getTrending();

    result.fold(
      (error) => emit(CategoryError(mapFailureToMessage(error))),
      (data) => emit(CategorySuccess(categorymodel: data)),
    );
  }

  Future<void> gettoprated() async {
    emit(CategoryLoading());
    final result = await categoryRepo.getToprated();

    result.fold(
      (error) => emit(CategoryError(mapFailureToMessage(error))),
      (data) => emit(CategorySuccess(categorymodel: data)),
    );
  }

  Future<void> getmostrecent() async {
    emit(CategoryLoading());
    final result = await categoryRepo.getmostrecent();

    result.fold(
      (error) => emit(CategoryError(mapFailureToMessage(error))),
      (data) => emit(CategorySuccess(categorymodel: data)),
    );
  }

  Future<void> getnewarrivals() async {
    emit(CategoryLoading());
    final result = await categoryRepo.getnewarrivals();

    result.fold(
      (error) => emit(CategoryError(mapFailureToMessage(error))),
      (data) => emit(CategorySuccess(categorymodel: data)),
    );
  }

  Future<void> getbestsellers() async {
    emit(CategoryLoading());
    final result = await categoryRepo.getbestseller();

    result.fold(
      (error) => emit(CategoryError(mapFailureToMessage(error))),
      (data) => emit(CategorySuccess(categorymodel: data)),
    );
  }
}
