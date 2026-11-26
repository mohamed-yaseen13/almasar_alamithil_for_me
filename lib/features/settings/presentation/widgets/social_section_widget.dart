import 'package:almasar_alamithil/features/settings/domain/entities/settings_entity.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/widgets/settings_social_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SocialSectionWidget extends StatelessWidget {
  const SocialSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SettingsEntity settingsEntity = context.read<SettingsProvider>().data!;
    if (!settingsEntity.hasSocial) {
      return SizedBox.shrink();
    }
    return Column(
      children: [
        Divider(color: Colors.grey.shade200),
        SettingsSocialListWidget(),
      ],
    );
  }
}
