import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/helper_function/contact.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/settings_entity.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class WhatsappWidget extends StatelessWidget {
  const WhatsappWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SettingsEntity settingsEntity = context.read<SettingsProvider>().data!;
    String? whats = settingsEntity.whatsapp;
    if (whats == null) {
      return SizedBox.shrink();
    }
    return InkWell(
      onTap: () {
        ContactHelper.openWhatsApp(whats, '');
      },
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xff60D76A),
        ),
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        child: SvgWidget(svg: AppImages.whatsppIcon, width: 30.w),
      ),
    );
  }
}
