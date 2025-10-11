import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thimar_ccic_2025_g1/features/sliders/cubit.dart';


class Sliders extends StatefulWidget {
  const Sliders({super.key});

  @override
  State<Sliders> createState() => _SlidersState();
}

class _SlidersState extends State<Sliders> {
  final cubit = SlidersCubit.instance();

  @override
  Widget build(BuildContext context) {
    cubit.getData();
    return BlocBuilder(
      bloc: cubit,
      buildWhen: (previous, current) => current is! SlidersUpdateIndicatorState,
      builder: (context, state) {
        if (state is SlidersLoadingState) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is SlidersSuccessState) {
          return Column(
            children: [
              SizedBox(
                height: 200,
                child: CarouselSlider(
                  options: CarouselOptions(
                    viewportFraction: 1,
                    height: 200,
                    autoPlay: true,
                    onPageChanged: (index, reason) {
                      cubit.updateIndicator(index);
                    },
                    autoPlayInterval: Duration(seconds: 3),
                  ),
                  items: List.generate(
                    state.list.length,
                    (index) => _Item(model: state.list[index]),
                  ),
                ),
              ),
              SizedBox(height: 8),
              BlocBuilder(
                  bloc: cubit,
                  buildWhen: (previous, current) => current is SlidersUpdateIndicatorState,
                  builder: (context, indicatorState) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        state.list.length,
                        (index) => Padding(
                          padding: EdgeInsetsDirectional.only(
                            end: index == state.list.length - 1 ? 0 : 4,
                          ),
                          child: CircleAvatar(
                              radius: 3.5,
                              backgroundColor: Theme.of(context).primaryColor.withValues(
                                    alpha: index == cubit.selectedSlider ? 1 : .5,
                                  )),
                        ),
                      ),
                    );
                  })
            ],
          );
        } else {
          return Text("${state.runtimeType}");
        }
      },
    );
  }
}

class _Item extends StatelessWidget {
  final SliderModel model;

  const _Item({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      child: Image.network(
        model.media,
        fit: BoxFit.fill,
        loadingBuilder: (context, child, loadingProgress) => Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
