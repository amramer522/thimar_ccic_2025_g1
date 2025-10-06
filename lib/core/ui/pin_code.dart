import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class PinCode extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  const PinCode({super.key, required this.controller, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      appContext: context,
      controller: controller,
      enableActiveFill: true,
      onChanged:onChanged,
      textStyle: TextStyle(color: Colors.white),
      cursorHeight: 16,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        activeColor: Colors.white,
        inactiveColor: Color(0xffF3F3F3),
        selectedFillColor: Theme
            .of(context)
            .primaryColor,
        activeFillColor: Theme
            .of(context)
            .primaryColor,
        inactiveFillColor: Theme.of(context).cardColor,
        fieldHeight: 60,
        fieldWidth: 70,
        borderRadius: BorderRadius.circular(16),
        selectedBorderWidth: 0,
        inactiveBorderWidth: 1,
      ),
      length: 4,
    );
  }
}
