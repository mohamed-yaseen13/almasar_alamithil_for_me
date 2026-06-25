import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/profile/user_avatar_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class WelcomeUserWidget extends StatelessWidget {
  const WelcomeUserWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.read<ProfileProvider>();
    return Row(
      children: [
        UserAvatarWidget(redius: 30),
        SizedBox(width: 8.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              LanguageProvider.translate(
                'home',
                'welcome_user',
              ).replaceAll('user', profileProvider.userEntity?.name ?? ''),
              style: context.text.titleMedium,
            ),
            Text(
              LanguageProvider.translate('home', 'welcome'),
              style: context.text.bodyMedium!.copyWith(
                color: context.colors.secondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
