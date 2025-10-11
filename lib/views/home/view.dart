import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thimar_ccic_2025_g1/core/logic/cache_helper.dart';
import 'package:thimar_ccic_2025_g1/core/logic/helper_methods.dart';
import 'package:thimar_ccic_2025_g1/core/logic/theme.dart';
import 'package:thimar_ccic_2025_g1/views/home/pages/favorites/view.dart';
import 'package:thimar_ccic_2025_g1/views/home/pages/my_account/view.dart';
import 'package:thimar_ccic_2025_g1/views/home/pages/my_orders/view.dart';
import 'package:thimar_ccic_2025_g1/views/home/pages/notifications/view.dart';
import 'package:thimar_ccic_2025_g1/views/login.dart';
import '../../features/change_theme/cubit.dart';
import 'pages/home/view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int currentPage = 0;

  final pages = [
    HomePage(),
    MyOrdersPage(),
    NotificationsPage(),
    FavoritesPage(),
    MyAccountPage(),
  ];

  final images = ['home.svg', 'my_orders.svg', 'notifications.svg', 'favorites.svg', 'my_account.svg'];
  final titles = ['الرئيسية', 'طلباتي', 'الإشعارات', 'المفضلة', 'حسابي'];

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
                CacheHelper.logout();
                goTo(LoginView(), canPop: false);
              },
              icon: Icon(
                Icons.logout,
                color: Colors.red,
              )),
        ],
      ),
      body: pages[currentPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentPage,
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        selectedFontSize: 12.sp,
        unselectedFontSize: 12.sp,
        selectedLabelStyle: TextStyle(height: 2),
        unselectedLabelStyle: TextStyle(height: 2),
        type: BottomNavigationBarType.fixed,
        unselectedItemColor: Color(0xffAED489),
        selectedItemColor: Colors.white,
        onTap: (value) {
          currentPage = value;
          setState(() {});
        },
        items: List.generate(
          images.length,
          (index) => BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/svg/${images[index]}',
              color: index==currentPage?Colors.white:null,
            ),
            label: titles[index],
          ),
        ),
      ),
    );
  }
}
