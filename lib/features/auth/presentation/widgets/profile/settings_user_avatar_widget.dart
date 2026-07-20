import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/profile/user_avatar_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SettingsUserAvatarWidget extends StatelessWidget {
  const SettingsUserAvatarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.read<ProfileProvider>();

    return Column(
      children: [
        Container(
          width: 155.w,
          height: 155.h,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: context.colors.primary),
          ),
          child: Padding(
            padding: EdgeInsets.all(4.sp),
            child: UserAvatarWidget(redius: 50),
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          profileProvider.userEntity?.name ?? LanguageProvider.translate('home', 'welcome'),
          style: context.text.titleMedium!.copyWith(
            color: context.colors.primary,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          profileProvider.userEntity?.phone ?? "",
          style: context.text.bodyMedium!.copyWith(color: Color(0xFF544C4C)),
        ),
      ],
    );
  }
}
