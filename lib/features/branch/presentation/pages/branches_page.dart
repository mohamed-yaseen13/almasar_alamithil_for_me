import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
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
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [BranchesListWidget()],
          ),
        ),
      ),
    );
  }
}
