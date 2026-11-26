import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branches_list_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/delivery_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../branch/presentation/providers/branch_selector_provider.dart';

extension DeliveryProviderOperations on DeliveryProvider {
  void selecteDeliveryMethod(DeliveryEntity entity) async {
    if (entity.id == 0) {
      final branchSelectorProvider = Constants.globalContext()
          .read<BranchSelectorProvider>();
      branchSelectorProvider.selectedEntity = null;
      onSelect(entity);
      Constants.globalContext().read<CarDetailsProvider>().rebuild();
    } else {
      await bottomSheetDialog(
        Container(
          constraints: BoxConstraints(maxHeight: .7.sh, minHeight: .3.sh),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
            child: BranchesListWidget(),
          ),
        ),
      );
    }
  }

  void reset() {
    selectedEntity = null;
  }
}
