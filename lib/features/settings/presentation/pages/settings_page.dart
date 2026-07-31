import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/profile/settings_user_avatar_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/widgets/settings_list_widget.dart';
import 'package:almasar_alamithil/features/settings/presentation/widgets/social_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/settings_social_list_widget.dart';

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
              if(LoginProvider.isUserType)SettingsUserAvatarWidget(),
              SettingsListWidget(),
              SocialSectionWidget(),
              SizedBox(height: 60.h),

            ],
          ),
        ),
      ),
    );
  }
}
