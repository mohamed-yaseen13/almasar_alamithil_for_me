import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/logo_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginWelcomeWidget extends StatelessWidget {
  const LoginWelcomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Text(
              LanguageProvider.translate('auth', 'enter_phone'),
              style: context.text.bodyMedium!.copyWith(
                color: Color(0xFF444444),
                fontSize: 16.sp,
              ),
            ),
            SizedBox(height: 24.h),
            LogoWidget(width: 185.w, height: 170.h),
          ],
        ),

      ],
    );
  }
}
