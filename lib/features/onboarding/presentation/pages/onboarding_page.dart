import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:almasar_alamithil/features/onboarding/presentation/widgets/onboarding_buttons_row_widget.dart';
import 'package:almasar_alamithil/features/onboarding/presentation/widgets/onboarding_page_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final onboardingProvider = context.watch<OnboardingProvider>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Scaffold(
        body: Column(
          children: [
            SizedBox(
              height: 0.8.sh,
              child: Stack(
                children: [
                  Positioned.fill(top: 0, child: OnboardingPageViewWidget()),
                  Positioned.directional(
                    textDirection: Directionality.of(context),
                    top: 64.h,
                    end: 4.w,
                    child: ButtonWidget(
                      borderRadius: 50.r,
                      height: 34.h,
                      width: 55.w,
                      onTap: () {
                        onboardingProvider.finishOnboarding();
                      },
                      text: 'skip',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: CustomBottomNavBarWidget(
          child: OnboardingButtonsRowWidget(),
        ),
      ),
    );
  }
}
