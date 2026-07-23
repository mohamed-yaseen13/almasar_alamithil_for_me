import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_selector_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/widgets/languages_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LanguagesPage extends StatelessWidget {
  const LanguagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.read<LanguageProvider>();
    final languageSelectorProvider = context.read<LanguageSelectorProvider>();

    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: Column(
        spacing: 12.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            LanguageProvider.translate('settings', 'language'),
            style: context.text.headlineLarge!.copyWith(fontSize: 20.sp),
          ),
          LanguagesListWidget(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: ButtonWidget(
              onTap: () {
                if (languageProvider.appLocal ==
                    languageSelectorProvider.selectedEntity!.locale) {
                  navPop();
                  return;
                }
                languageProvider.setLanguage(
                  languageSelectorProvider.selectedEntity!.locale,
                );
                languageProvider.changeLanguage();
              },
              text: 'save',
            ),
          ),
        ],
      ),
    );
  }
}
