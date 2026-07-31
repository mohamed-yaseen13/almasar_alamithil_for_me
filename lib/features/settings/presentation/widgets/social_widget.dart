import 'package:almasar_alamithil/core/helper_function/contact.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/social_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SocialWidget extends StatelessWidget {
  const SocialWidget({super.key, required this.socialEntity});
  final SocialEntity socialEntity;
  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: (){
      ContactHelper.launchLink(socialEntity.url);
    },child: SvgWidget(svg: socialEntity.icon,width: 30.w,));
  }
}
