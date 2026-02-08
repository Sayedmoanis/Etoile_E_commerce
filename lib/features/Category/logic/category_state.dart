import 'package:ecommerce/features/Category/data/model/category_model.dart';

abstract class CategoryState {}

class CategoryInitial extends CategoryState {}

class CategoryLoading extends CategoryState {}

class CategoryError extends CategoryState {
  final String message;
  CategoryError(this.message);
}

class CategorySuccess extends CategoryState {
  final Categorymodel categorymodel;

  CategorySuccess({required this.categorymodel});
}
