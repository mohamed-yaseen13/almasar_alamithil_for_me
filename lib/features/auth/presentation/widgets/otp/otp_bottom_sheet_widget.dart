import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/otp/enter_otp_text_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/otp/otp_form_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OtpBottomSheetWidget extends StatelessWidget {
  const OtpBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final otpProvider = context.watch<OtpProvider>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              LanguageProvider.translate('app_bar', 'otp'),
              style: context.text.headlineLarge!.copyWith(fontSize: 20.sp),
            ),
            SizedBox(height: 24.h),
            EnterOtpTextWidget(phone: otpProvider.phone),
            SizedBox(height: 24.h),
            SvgWidget(svg: AppImages.otpImage),
            SizedBox(height: 24.h),
            OtpFormWidget(),
            SizedBox(height: 24.h),
            ButtonWidget(
              onTap: () {
                otpProvider.submitOtpForm();
              },
              text: 'confirm',
            ),
            SizedBox(height: 24.h),
            GestureDetector(
              onTap: () {
                navPop();
              },
              child: Text(
                LanguageProvider.translate('auth', 'change_phone'),
                style: context.text.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
