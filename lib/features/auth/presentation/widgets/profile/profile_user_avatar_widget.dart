import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/profile/user_avatar_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileUserAvatarWidget extends StatelessWidget {
  final bool isUpdate;
  const ProfileUserAvatarWidget({super.key, this.isUpdate = false});

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.read<ProfileProvider>();

    return GestureDetector(
      onTap: () {
        profileProvider.pickProfileImage();
      },
      child: Stack(
        children: [
          UserAvatarWidget(redius: 50, isUpdate: isUpdate),
          Positioned(
            bottom: 0,
            right: 0,
            child: SvgWidget(svg: AppImages.pickImageIcon),
          ),
        ],
      ),
    );
  }
}
