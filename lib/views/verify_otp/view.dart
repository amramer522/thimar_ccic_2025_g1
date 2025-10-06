import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:thimar_ccic_2025_g1/core/ui/app_logo.dart';

import '../../core/ui/down_timer.dart';
import '../../core/ui/pin_code.dart';

class VerifyOTPView extends StatefulWidget {
  const VerifyOTPView({super.key});

  @override
  State<VerifyOTPView> createState() => _VerifyOTPViewState();
}

class _VerifyOTPViewState extends State<VerifyOTPView> {
  bool isTimerActive = true;
  final codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
                  "نسيت كلمة المرور",
                  style: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: "أدخل الكود المكون من 4 أرقام المرسل علي رقم الجوال"),
                    WidgetSpan(
                      child: Row(
                        children: [
                          Text(
                            "+9660548745",
                            textDirection: TextDirection.ltr,
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text("تغيير رقم الجوال"),
                          )
                        ],
                      ),
                    ),
                    // TextSpan(text: "+9660548745"),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              PinCode(
                controller: codeController,
                onChanged: (value) {
                  setState(() {});
                },
              ),
              SizedBox(height: 36.h),
              FilledButton(
                onPressed: codeController.text.length != 4
                    ? null
                    : () {
                        final code = codeController.text;
                        print('code $code');
                      },
                child: Text("تأكيد الكود"),
              ),
              SizedBox(height: 24.h),
              Text(
                'لم تستلم الكود ؟\n يمكنك إعادة إرسال الكود بعد',
                style: TextStyle(color: Color(0xff707070)),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              if (isTimerActive)
                Padding(
                  padding: EdgeInsets.only(bottom: 20.h),
                  child: DownTimer(
                    onComplete: () {
                      isTimerActive = false;
                      setState(() {});
                    },
                  ),
                )
              else
                Center(
                  child: OutlinedButton(
                    onPressed: () {
                      isTimerActive = true;
                      setState(() {});
                    },
                    child: Text("إعادة الإرسال"),
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }
}
