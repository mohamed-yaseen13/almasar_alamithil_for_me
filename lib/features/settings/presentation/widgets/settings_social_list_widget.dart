import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/widgets/setting_widget.dart';
import 'package:almasar_alamithil/features/settings/presentation/widgets/social_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SettingsSocialListWidget extends StatelessWidget {
  const SettingsSocialListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = context.read<SettingsProvider>();

    return Row(
      spacing: 15.w,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(settingsProvider.socialList.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: SocialWidget(
            socialEntity: settingsProvider.socialList[index],
          ),
        );
      }),
    );
  }
}
