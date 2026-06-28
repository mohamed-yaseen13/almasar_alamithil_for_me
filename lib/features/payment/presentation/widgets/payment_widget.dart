import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/payment/domain/entities/payment_entity.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class PaymentWidget extends StatelessWidget {
  const PaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentProvider = context.watch<PaymentProvider>();
    final PaymentEntity payment = paymentProvider.payment;
    final style = context.text.bodyMedium;

    final list = [
      {
        'text': payment.rentPriceString,
        "value": payment.getString(payment.rentPrice),
        "style": style,
      },
      {
        'text': LanguageProvider.translate('car', 'discount'),
        "value": payment.getString(payment.discount, isDiscount: true),
        "style": style!.copyWith(color: Color(0xFF16A34A)),
      },
      {
        'text': LanguageProvider.translate('car', 'tax'),
        "value": payment.getString(payment.tax),
        "style": style,
      },
      {
        'text': LanguageProvider.translate('car', 'total'),
        "value": payment.total.toString(),
        "style": style.copyWith(fontSize: 16.sp, color: Color(0xFF1A1C1E)),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(list.length, (index) {
        final entity = list[index];
        if (index == list.length - 1) {
          return Column(
            children: [
              Divider(color: Color(0xFFEDEDF3)),
              PaymentRow(entity: entity),
            ],
          );
        }
        return PaymentRow(entity: entity);
      }),
    );
  }
}

class PaymentRow extends StatelessWidget {
  const PaymentRow({super.key, required this.entity});

  final Map<String, Object?> entity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(entity['text'] as String, style: entity['style'] as TextStyle),
          Text(entity['value'] as String, style: entity['style'] as TextStyle),
        ],
      ),
    );
  }
}
