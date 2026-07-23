import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_inputs_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class UserLicenseWidget extends StatelessWidget {
  const UserLicenseWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.read<ProfileProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('auth', 'license'),
          style: context.text.titleMedium!.copyWith(
            color: context.colors.secondary,
          ),
        ),
        SizedBox(height: 8.h),
        ClipRRect(
          borderRadius: BorderRadiusDirectional.circular(16.r),
          child: InkWell(
            onTap: () {
              profileProvider.pickLicense();
            },
            child: profileProvider.showLicense(),
          ),
        ),
      ],
    );
  }
}
