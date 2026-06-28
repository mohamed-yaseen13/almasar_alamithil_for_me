import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/home/presentation/pages/home_page.dart';
import 'package:almasar_alamithil/features/nav/presentation/pages/nav_view.dart';
import 'package:flutter/material.dart';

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
      page: Scaffold(),
    ),
    NavItemEntity(title: '', icon: "", page: SizedBox()),
    NavItemEntity(
      title: "orders",
      icon: AppImages.navOrdersIcon,
      page: Scaffold(),
    ),
    NavItemEntity(
      title: "profile",
      icon: AppImages.navProfileIcon,
      page: Scaffold(),
    ),
  ];

  void setIndex(int index) {
    if (currentIndex == index) {
      return;
    }
    currentIndex = index;
    notifyListeners();
  }

  void goTo() {
    navPARU(NavView());
  }
}
