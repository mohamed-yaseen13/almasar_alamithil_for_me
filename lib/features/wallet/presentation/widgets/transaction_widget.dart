import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/wallet/domain/entities/operation_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionWidget extends StatelessWidget {
  final OperationEntity transaction;

  const TransactionWidget({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48.w,
          height: 48.h,
          decoration: BoxDecoration(
            color: transaction.isUp
                ? Color(0xFFFCC340).withAlpha(50)
                : Color(0xFFFFDAD6).withAlpha(50),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Center(
            child: SvgWidget(
              svg: AppImages.walletCarIcon,
              color: transaction.isUp ? Color(0xFF795900) : Color(0xFFBA1A1A),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LanguageProvider.translate('wallet', transaction.operation),
              style: context.text.bodyMedium,
            ),
            SizedBox(height: 4.h),
            Text(
              transaction.createdAt,
              style: context.text.bodyLarge!.copyWith(
                fontSize: 12.sp,
                color: Color(0xFF747682),
              ),
            ),
          ],
        ),
        Spacer(),
        Row(
          children: [
            SvgWidget(
              svg: transaction.isUp
                  ? AppImages.walletAddIcon
                  : AppImages.walletSubtractIcon,
            ),
            SizedBox(width: 4.w),
            Text(
              '${transaction.amount.toStringAsFixed(2)}${transaction.isUp ? "+" : "-"}',
              style: context.text.bodyMedium!.copyWith(
                color: transaction.isUp ? Color(0xFF795900) : Color(0xFFBA1A1A),
              ),
            ),
            SizedBox(width: 2.w),
            SvgWidget(
              svg: AppImages.walletCurrencyIcon,
              width: 20.w,
              height: 14.h,
              color: transaction.isUp ? Color(0xFF795900) : Color(0xFFBA1A1A),
            ),
          ],
        ),
      ],
    );
  }
}
