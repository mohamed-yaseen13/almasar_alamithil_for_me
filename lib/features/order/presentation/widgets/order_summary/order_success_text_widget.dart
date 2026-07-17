import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';

class OrderSuccessTextWidget extends StatelessWidget {
  const OrderSuccessTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        LanguageProvider.translate('order', 'order_done'),
        style: context.text.headlineLarge!.copyWith(color: Colors.green),
      ),
    );
  }
}
