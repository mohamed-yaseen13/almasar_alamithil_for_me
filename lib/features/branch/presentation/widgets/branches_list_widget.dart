import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/widgets/branch_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BranchesListWidget extends StatelessWidget {
  const BranchesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<BranchProvider>();

    return Builder(
      builder: (context) {
        if (provider.data == null) {
          return Center(child: CircularProgressIndicator());
        } else if (provider.data!.isEmpty) {
          return Center(
            child: Text(
              LanguageProvider.translate('branch', 'no_branches'),
              style: context.text.titleMedium!.copyWith(
                color: context.colors.primary,
              ),
            ),
          );
        } else {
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
      },
    );
  }
}
