import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/branch/domain/entities/branch_entity.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branch_status_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BranchNameAndStatusWidget extends StatelessWidget {
  final BranchEntity branch;

  const BranchNameAndStatusWidget({super.key, required this.branch});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              branch.name,
              style: context.text.titleMedium!.copyWith(
                color: context.colors.primary,
              ),
            ),
            BranchStatusWidget(branch: branch),
          ],
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            SvgWidget(svg: AppImages.branchLocationIcon),
            SizedBox(width: 4.w),
            Text(
              branch.location,
              style: context.text.bodyMedium!.copyWith(
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
