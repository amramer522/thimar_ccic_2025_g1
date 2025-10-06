import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thimar_ccic_2025_g1/core/logic/helper_methods.dart';
import 'package:thimar_ccic_2025_g1/core/logic/theme.dart';
import 'package:thimar_ccic_2025_g1/main.dart';
import 'package:thimar_ccic_2025_g1/views/login/view.dart';

import '../../features/change_theme/cubit.dart';
import 'widgets/categories/view.dart';
import 'widgets/products/view.dart';
import 'widgets/sliders/view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    ChangeThemeCubit cubit = BlocProvider.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              return Switch(
                value: AppTheme.isDark,
                onChanged: (value) {
                  cubit.toggleTheme();
                },
              );
            }),
        actions: [
          IconButton(
              onPressed: () {
                // API Logout
                pref.setBool('isLoggedIn', false);
                goTo(LoginView(), canPop: false);
              },
              icon: Icon(
                Icons.logout,
                color: Colors.red,
              )),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [Sliders(), Categories(), Products()],
        ),
      ),
    );
  }
}
