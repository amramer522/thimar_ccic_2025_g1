part of 'cubit.dart';
class ProductsStates {}

class ProductsLoadingState extends ProductsStates {}

class ProductsFailedState extends ProductsStates {
  final String msg;

  ProductsFailedState(this.msg);
}

class ProductsSuccessState extends ProductsStates {
  final List<ProductModel> list;

  ProductsSuccessState({required this.list});
}

