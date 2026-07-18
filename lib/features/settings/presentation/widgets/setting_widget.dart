import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/profile_setting_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingWidget extends StatelessWidget {
  final ProfileSettingEntity setting;

  const SettingWidget({super.key, required this.setting});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setting.onTap();
      },
      child: Row(
        children: [
          SvgWidget(svg: setting.icon),
          SizedBox(width: 12.w),
          Text(
            LanguageProvider.translate('settings', setting.name),
            style: context.text.titleMedium,
          ),
          Spacer(),
          Icon(Icons.arrow_forward_ios, size: 10.sp, color: Color(0xFFA0A7BA)),
        ],
      ),
    );
  }
}
