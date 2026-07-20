import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/branch/domain/entities/branch_entity.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branch_buttons_row_widget.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branch_details_list_widget.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branch_name_and_status_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../car/presentation/providers/car_details_provider.dart';
import '../providers/branch_selector_provider.dart';

class BranchWidget extends StatelessWidget {
  final BranchEntity branch;

  const BranchWidget({super.key, required this.branch});

  @override
  Widget build(BuildContext context) {
    bool inCarPage = context.read<CarDetailsProvider>().amIInCarPage;
    final provider = context.watch<BranchSelectorProvider>();
    bool showBorder = inCarPage && provider.isSelected(branch);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: showBorder?context.colors.primary: Color(0xFFE5E7EB)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            BranchNameAndStatusWidget(branch: branch),
            SizedBox(height: 12.h),
            Divider(color: Color(0xFFEDEDF3)),
            SizedBox(height: 12.h),
            BranchDetailsListWidget(branch: branch),
            SizedBox(height: 12.h),
            BranchButtonsRowWidget(entity: branch),
          ],
        ),
      ),
    );
  }
}
