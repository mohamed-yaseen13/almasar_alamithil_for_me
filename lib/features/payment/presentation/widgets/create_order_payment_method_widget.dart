import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/payment/domain/entities/payment_method_entity.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CreateOrderPaymentMethodWidget extends StatelessWidget {
  final PaymentMethodEntity entity;

  const CreateOrderPaymentMethodWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final paymentMethodProvider = context.read<PaymentMethodProvider>();
    final isSelected = paymentMethodProvider.isSelected(entity);

    return InkWell(
      onTap: () {
        paymentMethodProvider.onSelect(entity);
      },
      child: Container(
        width: 343.w,
        height: 58.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Color(0xFFC4C6D2)),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 40.w,
                child: Builder(
                  builder: (context) {
                    if(entity.icon.endsWith('svg')){
                      return SvgWidget(svg: entity.icon,width: entity.width,);
                    }
                    return Image.asset(entity.icon,width: entity.width,fit: BoxFit.fill,);
                  }
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                LanguageProvider.translate('payment', entity.name),
                style: context.text.bodyMedium,
              ),
              Spacer(),
              SvgWidget(
                svg: isSelected
                    ? AppImages.selectedCircleIcon
                    : AppImages.circleIcon,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
