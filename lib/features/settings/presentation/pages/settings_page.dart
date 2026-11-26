import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/profile/settings_user_avatar_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/widgets/settings_list_widget.dart';
import 'package:almasar_alamithil/features/settings/presentation/widgets/social_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'my_profile'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 24.h),
              if (LoginProvider.isUserType) SettingsUserAvatarWidget(),
              SettingsListWidget(),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Image.asset(AppImages.sab, width: .40.sw),
                  Spacer(),
                  Text(LanguageProvider.translate('settings', 'verified')),
                  SizedBox(width: 10.w),
                  Icon(
                    Icons.check_circle_rounded,
                    color: Colors.green,
                    size: 20.w,
                  ),
                ],
              ),
              SocialSectionWidget(),
              SizedBox(height: 60.h),
            ],
          ),
        ),
      ),
    );
  }
}
