import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OnboardingButtonsRowWidget extends StatelessWidget {
  const OnboardingButtonsRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final onboardingProvider = context.read<OnboardingProvider>();
    final index = onboardingProvider.currentPage;
    final count = onboardingProvider.pages.length;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        index == count - 1
            ? ButtonWidget(
                onTap: onboardingProvider.finishOnboarding,
                text: 'start_now',
                width: 130.w,
                borderRadius: 16.r,
              )
            : FloatingActionButton(
                backgroundColor: context.colors.primary,
                onPressed: () {
                  onboardingProvider.nextPage();
                },
                shape: CircleBorder(),
                child: Icon(Icons.arrow_back, color: Colors.white),
              ),

        if (index != 0)
          TextButton(
            onPressed: () {
              onboardingProvider.previousPage();
            },
            child: Text(
              LanguageProvider.translate('onboarding', 'back'),
              style: context.text.titleMedium!.copyWith(
                fontSize: 20.sp,
                color: context.colors.secondary,
              ),
            ),
          ),
      ],
    );
  }
}
