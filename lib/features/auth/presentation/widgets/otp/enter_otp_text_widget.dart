import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EnterOtpTextWidget extends StatelessWidget {
  final String phone;

  const EnterOtpTextWidget({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      color: Color(0xFF444444),
      fontSize: 16.sp,
    );
    return Text(
      LanguageProvider.translate(
        'auth',
        'enter_otp',
      ).replaceAll('num', phone.substring(phone.length - 4)),
      style: style,
      textAlign: TextAlign.center,
    );
  }
}
