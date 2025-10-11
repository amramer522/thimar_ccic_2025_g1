part of 'cubit.dart';

class CategoriesStates {}

class CategoriesLoadingState extends CategoriesStates {}

class CategoriesFailedState extends CategoriesStates {
  final DioException? exception;

  CategoriesFailedState({this.exception});

}

class CategoriesSuccessState extends CategoriesStates {
  final List<CategoryModel> list;

  CategoriesSuccessState({required this.list});
}
