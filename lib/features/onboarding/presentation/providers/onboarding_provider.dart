import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/helper_function/navigation.dart';
import '../../../../core/helper_function/prefs.dart';
import '../pages/onboarding_page.dart';

class OnboardingEntity {
  final String image;
  final String title;
  final String subTitle;

  OnboardingEntity({
    required this.image,
    required this.title,
    required this.subTitle,
  });
}

class OnboardingProvider extends ChangeNotifier {
  final List<OnboardingEntity> pages = [
    OnboardingEntity(
      image: AppImages.onboarding1,
      title: 'title1',
      subTitle: 'sub_title1',
    ),
    OnboardingEntity(
      image: AppImages.onboarding2,
      title: 'title2',
      subTitle: 'sub_title2',
    ),
    OnboardingEntity(
      image: AppImages.onboarding3,
      title: 'title3',
      subTitle: 'sub_title3',
    ),
  ];

  PageController pageController = PageController();
  int currentPage = 0;

  void nextPage() {
    if (currentPage < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      finishOnboarding();
    }
  }

  void previousPage() {
    pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void onPageChanged(int page) {
    currentPage = page;
    notifyListeners();
  }

  void finishOnboarding() async {
    await setIsFirstTime(false);
    Constants.globalContext().read<NavBarProvider>().goTo();
  }

  void goTo() {
    setIsFirstTime(false);
    navPR(OnboardingPage());
  }
}
