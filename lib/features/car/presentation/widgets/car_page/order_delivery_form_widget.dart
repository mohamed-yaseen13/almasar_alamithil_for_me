import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/validation_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/create_order/order_delivery_list_widget.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_selector_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderDeliveryFormWidget extends StatelessWidget {
  const OrderDeliveryFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final addressSelectorProvider = context.watch<AddressSelectorProvider>();
    final branchSelectorProvider = context.watch<BranchSelectorProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('car', 'receipt_method'),
          style: context.text.titleMedium,
        ),
        SizedBox(height: 12.h),
        DeliveryProvider.isStationSelected
            ? Text(
                LanguageProvider.translate(
                  'home',
                  context.read<StationSelectorProvider>().selectedEntity!.name,
                ),
                style: context.text.titleMedium,
              )
            : Column(
                children: [
                  OrderDeliveryListWidget(),
                  SizedBox(height: 8.h),
                  ValidationWidget(
                    conditions: [
                      {
                        "value":
                            addressSelectorProvider.selectedEntity == null &&
                            branchSelectorProvider.selectedEntity == null,
                        "text": "delivery_method_required",
                      },
                    ],
                  ),
                ],
              ),
      ],
    );
  }
}
