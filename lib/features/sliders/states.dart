part of 'cubit.dart';
class SlidersStates{}

class SlidersLoadingState extends SlidersStates{}
class SlidersSuccessState extends SlidersStates{
  final List<SliderModel> list;

  SlidersSuccessState({required this.list});

}
class SlidersFailedState extends SlidersStates{
  final DioException? exception;

  SlidersFailedState({this.exception});
}


class SlidersUpdateIndicatorState extends SlidersStates{}
