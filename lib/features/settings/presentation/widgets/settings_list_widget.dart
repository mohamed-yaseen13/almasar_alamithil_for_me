import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/widgets/setting_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SettingsListWidget extends StatelessWidget {
  const SettingsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = context.read<SettingsProvider>();

    return Column(
      children: List.generate(settingsProvider.profileSettings.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: SettingWidget(
            setting: settingsProvider.profileSettings[index],
          ),
        );
      }),
    );
  }
}
