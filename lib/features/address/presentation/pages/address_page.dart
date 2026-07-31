import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/address_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_lotties.dart';
import '../../../../core/widgets/loading_animation_widget.dart';

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AddressProvider>();

    return Scaffold(
      appBar: AppBarWidget(title: 'address'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.h),
        child: Builder(
          builder: (context) {
            if (provider.data == null) {
              return Center(child: LoadingAnimationWidget(gif: AppLottie.loading));
            } else if (provider.data!.isEmpty) {
              return Center(
                child: Text(
                  LanguageProvider.translate('address', 'no_addresses'),
                  style: context.text.titleMedium!.copyWith(
                    color: context.colors.primary,
                  ),
                ),
              );
            } else {
              return SingleChildScrollView(
                child: Column(
                  spacing: 0.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(provider.data!.length, (index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: AddressWidget(entity: provider.data![index]),
                    );
                  }),
                ),
              );
            }
          },
        ),
      ),
      bottomNavigationBar: CustomBottomNavBarWidget(
        child: ButtonWidget(
          onTap: () {
            provider.isEdit = false;
            provider.goToAddAddressPage();
          },
          text: 'add_address',
        ),
      ),
    );
  }
}
