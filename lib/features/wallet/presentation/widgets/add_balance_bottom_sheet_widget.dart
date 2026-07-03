import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/list_text_field_widget.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_operations.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddBalanceBottomSheetWidget extends StatelessWidget {
  const AddBalanceBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final walletProvider = context.watch<WalletProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              LanguageProvider.translate('wallet', 'add_balance'),
              style: context.text.headlineLarge!.copyWith(fontSize: 20.sp),
            ),
            SizedBox(height: 12.h),
            SvgWidget(svg: AppImages.walletManImage),
            SizedBox(height: 12.h),
            Form(
              key: walletProvider.formKey,
              child: ListTextFieldWidget(inputs: walletProvider.walletInputs),
            ),
            SizedBox(height: 12.h),
            ButtonWidget(
              onTap: () {
                walletProvider.submit();
              },
              text: 'confirm',
            ),
          ],
        ),
      ),
    );
  }
}
