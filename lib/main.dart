import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thimar_ccic_2025_g1/features/change_theme/cubit.dart';
import 'package:thimar_ccic_2025_g1/views/home/view.dart';
import 'package:thimar_ccic_2025_g1/views/home/widgets/categories/cubit/cubit.dart';
import 'package:thimar_ccic_2025_g1/views/home/widgets/products/cubit/cubit.dart';
import 'package:thimar_ccic_2025_g1/views/home/widgets/sliders/cubit/cubit.dart';
import 'package:thimar_ccic_2025_g1/views/login/cubit.dart';

import 'core/logic/helper_methods.dart';
import 'core/logic/theme.dart';
import 'generated/codegen_loader.g.dart';
import 'views/login/view.dart';
import 'views/verify_otp/view.dart';

late SharedPreferences pref;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  pref = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      startLocale:  Locale('ar'),
      assetLoader: CodegenLoader(),
      path: 'assets/langs', // <-- change the path of the translation files
      fallbackLocale: Locale('ar'),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLoggedIn = pref.getBool('isLoggedIn') ?? false;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (BuildContext context) => SlidersCubit()),
        BlocProvider(create: (BuildContext context) => CategoriesCubit()),
        BlocProvider(create: (BuildContext context) => ProductsCubit()),
        BlocProvider(create: (BuildContext context) => LoginCubit()),
        BlocProvider(create: (BuildContext context) => ChangeThemeCubit()),
      ],
      child: ScreenUtilInit(
        designSize: Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: false,
        child: Builder(builder: (context) {
          ChangeThemeCubit cubit = BlocProvider.of(context);

          return BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                return MaterialApp(
                  title: 'Flutter Demo',
                  localizationsDelegates: context.localizationDelegates,
                  supportedLocales: context.supportedLocales,
                  locale: context.locale,
                  navigatorKey: navigatorKey,
                  debugShowCheckedModeBanner: false,
                  themeMode: AppTheme.currentMode,
                  darkTheme: AppTheme.dark,
                  theme: AppTheme.light,
                  // home:  LoginView(),
                  home: isLoggedIn ? HomeView() : LoginView(),
                );
              });
        }),
      ),
    );
  }
}

/*
Light / Dark Theme
Localization
Service Locator (Get-It , Kiwi)
DioHelper
CacheHelper
 */
