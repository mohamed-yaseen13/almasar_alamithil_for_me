import 'package:almasar_alamithil/features/branch/domain/entities/branch_entity.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branch_detail_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BranchDetailsListWidget extends StatelessWidget {
  final BranchEntity branch;

  const BranchDetailsListWidget({super.key, required this.branch});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(branch.branchDetails.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: BranchDetailWidget(detail: branch.branchDetails[index]),
        );
      }),
    );
  }
}
