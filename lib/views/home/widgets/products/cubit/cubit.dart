import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thimar_ccic_2025_g1/core/logic/helper_methods.dart';

part 'model.dart';

part 'states.dart';

class ProductsCubit extends Cubit<ProductsStates> {
  ProductsCubit() : super(ProductsStates());

  static ProductsCubit instance() => BlocProvider.of(navigatorKey.currentContext!);

  Future<void> getData() async {
    emit(ProductsLoadingState());

    // get data
    final res = await Dio().get(
      'https://thimar.amr.aait-d.com/api/products',
      options: Options(
        headers: {
          'Accept-Language':navigatorKey.currentContext!.locale.languageCode
        }
      )
    );
    final list = ProductsData.fromJson(res.data).list;

    emit(ProductsSuccessState(list: list));
  }
}
