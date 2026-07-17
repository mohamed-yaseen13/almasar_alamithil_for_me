import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branch_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BranchesListWidget extends StatelessWidget {
  const BranchesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<BranchProvider>();

    if (provider.data.isNullOrEmpty()) {
      return const Center(child: SizedBox());
    }

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(provider.data!.length, (index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: BranchWidget(branch: provider.data![index]),
          );
        }),
      ),
    );
  }
}
