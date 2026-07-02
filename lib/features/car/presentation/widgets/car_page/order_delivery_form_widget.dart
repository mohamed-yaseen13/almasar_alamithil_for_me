import 'package:almasar_alamithil/core/widgets/validation_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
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
    final deliveryProvider = context.watch<DeliveryProvider>();
    final addressSelectorProvider = context.read<AddressSelectorProvider>();
    final stationSelectorProvider = context.read<StationSelectorProvider>();
    // TODO make one form only in all car page
    // TODO make widget selected if only seelct address or branch
    // TODO make branch show options of branches like address without delete edit icon
    return Form(
      key: deliveryProvider.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderDeliveryListWidget(),
          SizedBox(height: 8.h),
          ValidationWidget(
            conditions: [
              {
                "value":
                    deliveryProvider.selectedEntity == null ||
                    (deliveryProvider.selectedEntity?.id == 0 &&
                        addressSelectorProvider.selectedEntity == null) ||
                    (deliveryProvider.selectedEntity?.id == 1 &&
                        stationSelectorProvider.selectedEntity == null),
                "text": "delivery_method_required",
              },
            ],
          ),
        ],
      ),
    );
  }
}
