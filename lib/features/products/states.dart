part of 'cubit.dart';
class ProductsStates {}

class ProductsLoadingState extends ProductsStates {}

class ProductsFailedState extends ProductsStates {
  final DioException? exception;

  ProductsFailedState({this.exception});
}

class ProductsSuccessState extends ProductsStates {
  final List<ProductModel> list;

  ProductsSuccessState({required this.list});
}

