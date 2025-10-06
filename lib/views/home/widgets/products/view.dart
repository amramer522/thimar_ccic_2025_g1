import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:thimar_ccic_2025_g1/generated/locale_keys.g.dart';
import 'package:thimar_ccic_2025_g1/views/home/widgets/products/cubit/cubit.dart';

class Products extends StatelessWidget {
  const Products({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = ProductsCubit.instance();
    cubit.getData();

    return Padding(
      padding: EdgeInsets.only(top: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(start: 16.w),
            child: Text(
              LocaleKeys.products.tr(),
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              if (state is ProductsLoadingState) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is ProductsSuccessState) {
                return GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  padding: EdgeInsets.all(16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 163 / 202),
                  itemBuilder: (context, index) => _Item(
                    model: state.list[index],
                  ),
                  itemCount: state.list.length,
                );
              } else {
                return Text("$state");
              }
            },
          ),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final ProductModel model;

  const _Item({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r), boxShadow: [
        BoxShadow(
          offset: Offset(0, 4),
          blurRadius: 4,
          spreadRadius: 0,
          blurStyle: BlurStyle.outer,
          color: Theme.of(context).shadowColor.withValues(alpha: .25),
        )
      ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Stack(
                alignment: AlignmentDirectional.topEnd,
                children: [
                  Image.network(
                    model.image,
                    width: double.infinity,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(color: Theme.of(context).primaryColor),
                    child: Text(
                      '${(model.discount * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            model.title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).primaryColor,
            ),
          ),
          Text(
            'السعر / 1 ${model.unit.name}',
            style: TextStyle(
              color: Color(0xff808080),
              fontSize: 12.sp,
              fontWeight: FontWeight.w200,
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                          text: LocaleKeys.sar.tr(namedArgs: {
                            'num': model.priceAfterDiscount.toString(),
                          }),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).primaryColor,
                          )),
                      TextSpan(
                        text: LocaleKeys.sar.tr(
                          namedArgs: {
                            'num':model.priceBeforeDiscount.toString()
                          }
                        ),
                        style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w200,
                            decoration: TextDecoration.lineThrough),
                      )
                    ],
                  ),
                ),
              ),
              FloatingActionButton(
                onPressed: () {},
                child: Icon(
                  Icons.add,
                  color: Colors.white,
                ),
                backgroundColor: Theme.of(context).primaryColor,
                mini: true,
              )
            ],
          ),
        ],
      ),
    );
  }
}
