import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thimar_ccic_2025_g1/core/logic/helper_methods.dart';

part 'model.dart';

part 'states.dart';

class SlidersCubit extends Cubit<SlidersStates> {
  SlidersCubit() : super(SlidersStates());

  static SlidersCubit instance() => BlocProvider.of(navigatorKey.currentContext!);

  void getData() async {
    emit(SlidersLoadingState());

    final response = await Dio().get('https://thimar.amr.aait-d.com/api/sliders');
    final model = SlidersData.fromJson(response.data);
    emit(SlidersSuccessState(list: model.list));
  }

  int selectedSlider = 0;

  void updateIndicator(int index) {
    selectedSlider = index;
    emit(SlidersUpdateIndicatorState());
  }
}
