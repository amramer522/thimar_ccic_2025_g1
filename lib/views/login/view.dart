import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:thimar_ccic_2025_g1/core/ui/app_logo.dart';
import 'package:thimar_ccic_2025_g1/generated/locale_keys.g.dart';
import 'package:thimar_ccic_2025_g1/views/login/cubit.dart';

import '../../core/ui/down_timer.dart';
import '../../core/ui/pin_code.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    final cubit = LoginCubit.instance();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.r).copyWith(top: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppLogo(),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                 LocaleKeys.welcomeAgain.tr(),
                  style: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text("يمكنك تسجيل الدخول الأن"),
              SizedBox(height: 24.h),
              TextFormField(
                controller: cubit.phoneController,
                decoration: InputDecoration(labelText: 'رقم الجوال'),
              ),
              SizedBox(height: 16.h),
              TextFormField(
                controller: cubit.passwordController,
                decoration: InputDecoration(labelText: 'كلمة المرور'),
              ),
              SizedBox(height: 36.h),
              BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) {
                    bool isLoading = state is LoginLoadingState;
                    return FilledButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              cubit.sendData();
                            },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isLoading)
                            Padding(
                              padding: EdgeInsetsDirectional.only(end: 8),
                              child: SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: .5,
                                ),
                              ),
                            ),
                          Text(LocaleKeys.login.tr()),
                        ],
                      ),
                    );
                  }),
              TextButton(
                onPressed: () {
                  bool isEnglish = context.locale.languageCode=='en';
                  context.setLocale(Locale(isEnglish?'ar':'en'));
                },
                child: Text(
                  context.locale.languageCode.toUpperCase(),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
/*
locaization
Change Theme
Service Locator (Multi Bloc Provider)
Shared Preferences
UI
API





 */
