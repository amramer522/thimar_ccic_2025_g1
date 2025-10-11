import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thimar_ccic_2025_g1/core/logic/cache_helper.dart';
import 'package:thimar_ccic_2025_g1/core/logic/dio_helper.dart';
import 'package:thimar_ccic_2025_g1/features/login/model.dart';
import 'package:thimar_ccic_2025_g1/views/home/view.dart';
import '../../core/logic/helper_methods.dart';
import '../../main.dart';

part 'states.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginStates());

  static LoginCubit instance() => BlocProvider.of(navigatorKey.currentContext!);

  final phoneController = TextEditingController(text: '966550011223344');
  final passwordController = TextEditingController(text: '123456789');

  Future<void> sendData() async {
    emit(LoginLoadingState());
    final res = await DioHelper.sendData('login', data: {
      'phone': phoneController.text,
      'password': passwordController.text,
      'device_token': 'dssaddsadsa',
      'type': Platform.operatingSystem,
      'user_type': 'client',
    });

    if (res.isSuccess) {

      final model = UserData.fromJson(res.data).model;



      showMsg('تم تسجيل الدخول بنجاح');
      CacheHelper.saveUserData= model;
      emit(LoginSuccessState());
      goTo(HomeView(), canPop: false);
    } else {
      showMsg(res.msg, isError: true);
      emit(LoginFailedState(exception: res.exception));
    }
  }
}
