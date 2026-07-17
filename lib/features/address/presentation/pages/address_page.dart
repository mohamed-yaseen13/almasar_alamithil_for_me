import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/address_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AddressProvider>();
    if (provider.data.isNullOrEmpty()) {
      return const Center(child: SizedBox());
    }
    return Scaffold(
      appBar: AppBarWidget(title: 'address'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              ...List.generate(provider.data!.length, (index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: AddressWidget(entity: provider.data![index]),
                );
              }),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBarWidget(
        child: ButtonWidget(
          onTap: () {
            provider.goToAddAddressPage();
          },
          text: 'add_address',
        ),
      ),
    );
  }
}
