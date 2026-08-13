import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/core/widgets/custom_bottom_nav_bar_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/profile/profile_form_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/profile/profile_user_avatar_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/profile/user_license_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../settings/presentation/providers/settings_provider.dart';

class ProfilePage extends StatelessWidget {
  final String? text;
  final bool isUpdate;

  const ProfilePage({super.key, this.text, this.isUpdate = false});

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();
    final settings = context.watch<SettingsProvider>();
    return Scaffold(
      appBar: AppBarWidget(title: text ?? 'continue'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            children: [
              SizedBox(height: 24.h),
              ProfileUserAvatarWidget(isUpdate: isUpdate),
              SizedBox(height: 24.h),
              ProfileFormWidget(),
              SizedBox(height: 24.h),
              if((settings.data?.showLicense??false))...[
                UserLicenseWidget(),
                SizedBox(height: 24.h),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBarWidget(
        child: ButtonWidget(
          onTap: () {
            profileProvider.submit();
          },
          text: 'confirm',
        ),
      ),
    );
  }
}
