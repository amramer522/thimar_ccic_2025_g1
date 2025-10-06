import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';

class DownTimer extends StatelessWidget {
  final VoidCallback onComplete;
  const DownTimer({super.key, required this.onComplete});

  @override
  Widget build(BuildContext context) {
    return CircularCountDownTimer(
      width: 66,
      height: 69,
      duration: 5,
      isReverse: true,
      isReverseAnimation: true,
      onComplete: onComplete,
      textStyle: TextStyle(
          color: Theme.of(context).primaryColor,
          fontSize: 21
      ),
      textFormat: CountdownTextFormat.MM_SS,
      fillColor: Theme.of(context).primaryColor,
      ringColor: Color(0xffD8D8D8),
    );
  }
}
