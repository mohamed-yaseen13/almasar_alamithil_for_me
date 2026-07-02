import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/favorite/presentation/pages/favorite_page.dart';
import 'package:almasar_alamithil/features/home/presentation/pages/home_page.dart';
import 'package:almasar_alamithil/features/nav/presentation/pages/nav_view.dart';
import 'package:almasar_alamithil/features/order/presentation/pages/all_orders_page.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/all_orders_filter_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/pages/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NavItemEntity {
  final String title;
  final String icon;
  final Widget page;

  NavItemEntity({required this.title, required this.icon, required this.page});
}

class NavBarProvider extends ChangeNotifier {
  int currentIndex = 0;

  List<NavItemEntity> navItems = [
    NavItemEntity(title: "home", icon: AppImages.navHomeIcon, page: HomePage()),
    NavItemEntity(
      title: "favorite",
      icon: AppImages.navFavoriteIcon,
      page: FavoritePage(),
    ),
    // NavItemEntity(title: '', icon: "", page: SizedBox()),
    NavItemEntity(
      title: "orders",
      icon: AppImages.navOrdersIcon,
      page: AllOrdersPage(),
    ),
    NavItemEntity(
      title: "profile",
      icon: AppImages.navProfileIcon,
      page: SettingsPage(),
    ),
  ];

  void setIndex(int index) {
    if (currentIndex == index) {
      return;
    }
    currentIndex = index;
    if (index == 2) {
      Constants.globalContext().read<AllOrdersFilterProvider>().initFilter();
    }
    notifyListeners();
  }

  void goTo() {
    navPARU(NavView());
  }
}
