import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branch_filters_list_widget.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branches_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BranchesPage extends StatelessWidget {
  const BranchesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'branches'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              BranchFiltersListWidget(),
              SizedBox(height: 12.h),
              BranchesListWidget(),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
