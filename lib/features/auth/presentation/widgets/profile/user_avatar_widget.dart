import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class UserAvatarWidget extends StatelessWidget {
  final double redius;
  final bool isUpdate;

  const UserAvatarWidget({super.key, this.redius = 30, this.isUpdate = false});

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.read<ProfileProvider>();
    return CircleAvatar(
      foregroundImage: isUpdate
          ? profileProvider.showUserImage()
          : profileProvider.showAvataImage(),
      radius: redius.r,
      backgroundColor: Colors.white,
    );
  }
}
