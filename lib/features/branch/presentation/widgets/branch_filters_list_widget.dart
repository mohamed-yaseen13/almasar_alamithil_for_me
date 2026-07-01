import 'package:almasar_alamithil/features/branch/presentation/providers/branch_filter_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branch_filter_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BranchFiltersListWidget extends StatelessWidget {
  const BranchFiltersListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final branchFilterProvider = context.watch<BranchFilterProvider>();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(branchFilterProvider.filters.length, (index) {
          return Padding(
            padding: EdgeInsetsDirectional.only(end: 18.w),
            child: BranchFilterWidget(
              entity: branchFilterProvider.filters[index],
            ),
          );
        }),
      ),
    );
  }
}
