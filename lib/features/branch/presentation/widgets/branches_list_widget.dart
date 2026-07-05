import 'package:almasar_alamithil/features/branch/presentation/providers/branch_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branch_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BranchesListWidget extends StatelessWidget {
  const BranchesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final branchProvider = context.read<BranchProvider>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(branchProvider.branches.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: BranchWidget(branch: branchProvider.branches[index]),
        );
      }),
    );
  }
}
