import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/core/dialog/guest_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/prefs.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/favorite/presentation/pages/favorite_page.dart';
import 'package:almasar_alamithil/features/favorite/presentation/providers/favorite_provider.dart';
import 'package:almasar_alamithil/features/home/presentation/pages/home_page.dart';
import 'package:almasar_alamithil/features/nav/presentation/pages/nav_view.dart';
import 'package:almasar_alamithil/features/order/presentation/pages/all_orders_page.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/all_orders_filter_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/orders_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/pages/settings_page.dart';
import 'package:almasar_alamithil/features/zone/presentation/providers/cities_provider.dart';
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
    if (Constants.globalContext().read<LoginProvider>().isUser)
      NavItemEntity(
        title: "home",
        icon: AppImages.navHomeIcon,
        page: HomePage(),
      ),
    if (Constants.globalContext().read<LoginProvider>().isUser)
      NavItemEntity(
        title: "favorite",
        icon: AppImages.navFavoriteIcon,
        page: FavoritePage(),
      ),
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

  void setIndex(int index) async {
    if (currentIndex == index) {
      return;
    }

    if ([1, 2].contains(index) && !ProfileProvider.isLogin) {
      await bottomSheetDialog(GuestDialog());
      return;
    }
    currentIndex = index;
    if (index == 1) {
      Constants.globalContext().read<FavoriteProvider>().goToPage({'page': 1});
    }

    if (index == 2) {
      if (Constants.globalContext().read<LoginProvider>().isUser) {
        Constants.globalContext().read<AllOrdersFilterProvider>().initFilter();
        Constants.globalContext().read<OrdersProvider>().goToPage({'page': 1});
      } else {
        // driver
      }
    }
    notifyListeners();
  }

  void goTo() {
    setIndex(0);
    String? login = sharedPreferences.getString('token');
    if (!login.isNullOrEmpty()) {
      Constants.globalContext().read<ProfileProvider>().getProfile();
      Constants.globalContext().read<AddressProvider>().refresh();
      Constants.globalContext().read<CitiesProvider>().refresh();
    }
    navPARU(NavView());
  }
}
