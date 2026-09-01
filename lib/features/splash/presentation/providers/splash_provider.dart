import 'package:almasar_alamithil/core/helper_function/api.dart';
import 'package:almasar_alamithil/features/banners/presentation/providers/banners_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/home_car_provider.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
import 'package:almasar_alamithil/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:almasar_alamithil/features/sections/presentation/providers/section_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:almasar_alamithil/features/rental_conditions/presentation/providers/rental_conditions_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/dialog/update_dialog.dart';
import '../../../../core/helper_function/prefs.dart';
import '../../../settings/domain/entities/settings_entity.dart';

class SplashProvider extends ChangeNotifier {
  void startApp() async {
    await ApiHandel.getInstance.reLogin('');
    Constants.globalContext().read<HomeCarProvider>().refresh();
    Constants.globalContext().read<SectionProvider>().refresh();

    await Future.wait([
      Constants.globalContext().read<BannersProvider>().refresh(),
      Constants.globalContext().read<SettingsProvider>().refresh(),
      Constants.globalContext().read<RentalConditionsProvider>().refresh(),
    ]);

    Constants.globalContext().read<StationProvider>().refresh();

    Constants.globalContext().read<BranchProvider>().refresh();

    // await delay(1000);
    // isEndAnimation= true;
    var settingsProvider = Provider.of<SettingsProvider>(
      Constants.globalContext(),
      listen: false,
    );
    SettingsEntity? settings = settingsProvider.data;
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    if (int.parse(packageInfo.buildNumber) < settings!.version) {
      await updateAppDialog(settings);
      if (settings.mustUpdate) {
        return;
      }
    }
    //     Provider.of<AuthProvider>(Constants.globalContext(),listen: false).getProfile(fromSplash: true);
    // }else{
    //   Provider.of<AuthProvider>(Constants.globalContext(), listen: false).goToLoginPage();
    // }
    if (getIsFirstTime()) {
      // First time - go to onboarding
      Provider.of<OnboardingProvider>(
        Constants.globalContext(),
        listen: false,
      ).goTo();
    } else {
      Provider.of<NavBarProvider>(
        Constants.globalContext(),
        listen: false,
      ).goTo();
      // Not first time - check for auth token
      // String? token = sharedPreferences.getString('token');
      // if (token != null) {
      //   // User is logged in - go to main layout
      //   Provider.of<NavigationBarProvider>(
      //     Constants.globalContext(),
      //     listen: false,
      //   ).goToPage();
      // } else {
      //   // User not logged in - go to login
      //   Provider.of<NavigationBarProvider>(
      //     Constants.globalContext(),
      //     listen: false,
      //   ).goToPage();
      //   Provider.of<AdsProvider>(
      //     Constants.globalContext(),
      //     listen: false,
      //   ).getData();
      //   Provider.of<CategoriesProvider>(
      //     Constants.globalContext(),
      //     listen: false,
      //   ).getData();
      //   Provider.of<SubCategoryHomeProvider>(
      //     Constants.globalContext(),
      //     listen: false,
      //   ).getData();
      //   Provider.of<ChatsProvider>(
      //     Constants.globalContext(),
      //     listen: false,
      //   ).getChats();
    }
  }

  void clear() {
    // introEntity = null;
    notifyListeners();
  }
}
