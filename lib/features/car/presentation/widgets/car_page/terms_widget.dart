import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/checkbox_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_inputs_operations.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class TermsWidget extends StatelessWidget {
  const TermsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final createOrderProvider = context.watch<CreateOrderProvider>();

    return Row(
      children: [
        CheckBoxWidget(
          check: createOrderProvider.isAcceptTerms,
          onChange: (value) {
            createOrderProvider.toggleAcceptTerms();
          },
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            LanguageProvider.translate('car', 'terms'),
            style: context.text.bodyMedium!.copyWith(fontSize: 12.sp),
            softWrap: true,
          ),
        ),
      ],
    );
  }
}
