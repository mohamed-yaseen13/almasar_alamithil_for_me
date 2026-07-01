import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/wallet/presentation/widgets/add_balance_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletCardWidget extends StatelessWidget {
  final String balance;

  const WalletCardWidget({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colors.primary,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            offset: Offset(0.w, 8.h),
            blurRadius: 10.r,
            spreadRadius: -6.r,
            color: Color(0xFF000000).withAlpha(20),
          ),
          BoxShadow(
            offset: Offset(0.w, 20.h),
            blurRadius: 25.r,
            spreadRadius: -5.r,
            color: Color(0xFF000000).withAlpha(20),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          top: 24.h,
          bottom: 12.h,
          start: 30.w,
          end: 10.w,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                SvgWidget(svg: AppImages.walletWalletIcon2),
                SizedBox(width: 8.w),
                Text(
                  LanguageProvider.translate('wallet', 'wallet_balance'),
                  style: context.text.bodyMedium!.copyWith(
                    color: Color(0xFFFFFFFF).withAlpha(200),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  balance,
                  style: context.text.titleMedium!.copyWith(
                    fontSize: 36.sp,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 8.w),
                SvgWidget(svg: AppImages.walletCurrencyIcon),
              ],
            ),
            SizedBox(height: 24.h),
            Row(
              children: [
                Spacer(),
                ButtonWidget(
                  onTap: () async {
                    await showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (bottomSheetContext) {
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: MediaQuery.of(
                              bottomSheetContext,
                            ).viewInsets.bottom,
                          ),
                          child: AddBalanceBottomSheetWidget(),
                        );
                      },
                    );
                  },
                  text: 'add_balance',
                  color: Colors.white.withAlpha(50),
                  width: 130.w,
                  widget: Icon(Icons.add, color: Colors.white, size: 20.sp),
                  borderRadius: 14.r,
                  widgetAfterText: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
