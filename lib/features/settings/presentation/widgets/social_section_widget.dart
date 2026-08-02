import 'package:almasar_alamithil/features/settings/domain/entities/settings_entity.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/widgets/settings_social_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../language/presentation/provider/language_provider.dart';

class SocialSectionWidget extends StatelessWidget {
  const SocialSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SettingsEntity settingsEntity = context.read<SettingsProvider>().data!;
    if(!settingsEntity.hasSocial){
      return SizedBox.shrink();
    }
    return Column(
      children: [
        // SizedBox(height: 10.h),
        // Text(LanguageProvider.translate('settings', 'contact_us')),
        Divider(color: Colors.grey.shade200,),
        // SizedBox(height: 10.h),
        SettingsSocialListWidget(),
      ],
    );
  }
}
