import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/addresses_list_widget.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branches_list_widget.dart';
import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/delivery_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension DeliveryProviderOperations on DeliveryProvider {
  void selecteDeliveryMethod(DeliveryEntity entity) async {
    if (entity.id == 0) {
      await bottomSheetDialog(AddressesListWidget());
    } else {
      await bottomSheetDialog(
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
          child: BranchesListWidget(),
        ),
      );
    }
  }

  void reset() {
    selectedEntity = null;
  }
}
