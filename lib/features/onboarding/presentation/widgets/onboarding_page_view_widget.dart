import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:almasar_alamithil/features/onboarding/presentation/widgets/onboarding_dots_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OnboardingPageViewWidget extends StatelessWidget {
  const OnboardingPageViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final onboardingProvider = context.read<OnboardingProvider>();

    return PageView.builder(
      controller: onboardingProvider.pageController,
      onPageChanged: onboardingProvider.onPageChanged,
      itemCount: onboardingProvider.pages.length,
      itemBuilder: (context, index) {
        final page = onboardingProvider.pages[index];
        return Column(
          children: [
            Expanded(
              child: SvgWidget(svg: page.image, fit: BoxFit.cover),
            ),
            SizedBox(height: 32.h),
            OnboardingDotsWidget(
              count: onboardingProvider.pages.length,
              currentIndex: index,
            ),
            SizedBox(height: 24.h),
            Text(
              LanguageProvider.translate('onboarding', page.title),
              style: context.text.titleMedium!.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 18.sp,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              LanguageProvider.translate('onboarding', page.subTitle),
              style: context.text.titleMedium!,
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
    );
  }
}
