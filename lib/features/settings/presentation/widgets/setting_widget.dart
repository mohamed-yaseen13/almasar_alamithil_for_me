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
    return InkWell(
      onTap: () {
        setting.onTap();
      },
      child: Row(
        children: [
          Builder(
            builder: (context) {
              if(setting.icon.endsWith('svg')){
                return SvgWidget(svg: setting.icon,width: 42.w,);
              }
              return Image.asset(setting.icon,width: 42.w,height: 42.w,);

            }
          ),
          SizedBox(width: 12.w),
          Text(
            LanguageProvider.translate('settings', setting.name),
            style: context.text.titleMedium,
          ),
          Spacer(),
          if(setting.haveArrow)Icon(Icons.arrow_forward_ios, size: 10.sp, color: Color(0xFFA0A7BA)),
          if(setting.tail!=null)
            Text(
              LanguageProvider.translate('settings', setting.tail!),
              style: context.text.titleMedium,
            ),
        ],
      ),
    );
  }
}
