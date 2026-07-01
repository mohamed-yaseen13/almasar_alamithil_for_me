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
    final addressProvider = context.watch<AddressProvider>();
    return Scaffold(
      appBar: AppBarWidget(title: 'address'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              ...List.generate(addressProvider.list.length, (index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: AddressWidget(
                    entity: addressProvider.list[index],
                    readOnly: true,
                  ),
                );
              }),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBarWidget(
        child: ButtonWidget(
          onTap: () {
            addressProvider.goToAddAddressPage();
          },
          text: 'add_address',
          borderRadius: 16.r,
        ),
      ),
    );
  }
}
