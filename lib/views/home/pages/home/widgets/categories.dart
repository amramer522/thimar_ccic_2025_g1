import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thimar_ccic_2025_g1/features/categories/cubit.dart';
import 'package:thimar_ccic_2025_g1/generated/locale_keys.g.dart';


class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  final cubit = CategoriesCubit.instance();

  @override
  Widget build(BuildContext context) {
    cubit.getData();
    return Container(
      height: 167,
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(start: 16),
            child: Text(
              LocaleKeys.categories.tr(),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                if (state is CategoriesLoadingState) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is CategoriesSuccessState) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (context, index) => _Item(
                      model: state.list[index],
                    ),
                    itemCount: state.list.length,
                  );
                } else {
                  return Text("${state.runtimeType}");
                }
              },
            ),
          )
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final CategoryModel model;

  const _Item({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(end: 16),
      child: Column(
        children: [
          Container(
            height: 74,
            width: 74,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Image.network(
                model.image,
                height: 48,
                width: 48,
                fit: BoxFit.fill,
              ),
            ),
          ),
          SizedBox(height: 2),
          Text(model.title),
        ],
      ),
    );
  }
}
