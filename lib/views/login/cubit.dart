import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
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

    try {
      final resp = await Dio().post('https://thimar.amr.aait-d.com/api/login', data: {
        'phone': phoneController.text,
        'password': passwordController.text,
        'device_token': 'dssaddsadsa',
        'type': Platform.operatingSystem,
        'user_type': 'client',
      });
      print(resp.data);
      showMsg('تم تسجيل الدخول بنجاح');
    } on DioException catch (ex) {
      print(ex.response?.data);

      final msg = ex.response?.data['message'];
      showMsg(msg,isError: true);
    }
    emit(LoginSuccessState());
    pref.setBool('isLoggedIn', true);
    goTo(HomeView(),canPop: false);
  }
}
