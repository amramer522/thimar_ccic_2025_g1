import 'dart:math';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thimar_ccic_2025_g1/core/logic/dio_helper.dart';
import 'package:thimar_ccic_2025_g1/core/logic/helper_methods.dart';

part 'model.dart';

part 'states.dart';

class CategoriesCubit extends Cubit<CategoriesStates> {
  CategoriesCubit() : super(CategoriesStates());

  static CategoriesCubit instance() => BlocProvider.of(navigatorKey.currentContext!);

  void getData() async {
    emit(CategoriesLoadingState());
    final res = await DioHelper.getData('categories');

    if (res.isSuccess) {
      final model = CategoriesData(res.data);
      emit(CategoriesSuccessState(list: model.list));
    } else {
      emit(CategoriesFailedState(exception: res.exception));
    }
  }
}
