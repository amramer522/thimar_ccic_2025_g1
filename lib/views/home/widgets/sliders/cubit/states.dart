part of 'cubit.dart';
class SlidersStates{}

class SlidersLoadingState extends SlidersStates{}
class SlidersSuccessState extends SlidersStates{
  final List<SliderModel> list;

  SlidersSuccessState({required this.list});

}


class SlidersUpdateIndicatorState extends SlidersStates{}
