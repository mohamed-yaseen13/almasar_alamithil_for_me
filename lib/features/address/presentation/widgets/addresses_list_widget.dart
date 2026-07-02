import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/address_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddressesListWidget extends StatelessWidget {
  const AddressesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO make this statful and add var address entity? here the on tap set in provider
    final addressProvider = context.watch<AddressProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LanguageProvider.translate('address', 'select_address'),
            style: context.text.titleMedium,
          ),
          SizedBox(height: 12.h),
          ...List.generate(addressProvider.list.length, (index) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: AddressWidget(entity: addressProvider.list[index]),
            );
          }),
          SizedBox(height: 24.h),
          ButtonWidget(
            onTap: () {
              navPop();
            },
            text: 'confirm_address',
            borderRadius: 16.r,
            height: 56.h,
          ),
        ],
      ),
    );
  }
}
