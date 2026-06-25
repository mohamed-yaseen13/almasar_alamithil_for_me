import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TimerWidget extends StatelessWidget {
  const TimerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final otpProvider = context.read<OtpProvider>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        GestureDetector(
          onTap: () {
            otpProvider.resend();
          },
          child: Text(
            LanguageProvider.translate('auth', 'resend_otp'),
            style: context.text.bodyMedium!.copyWith(
              color: otpProvider.counter == 0
                  ? context.colors.primary
                  : context.colors.secondary,
            ),
          ),
        ),
        Text(
          convertSecToMin(otpProvider.counter),
          style: context.text.bodyMedium!.copyWith(
            color: otpProvider.counter == 0
                ? context.colors.secondary
                : context.colors.primary,
          ),
        ),
      ],
    );
  }
}
