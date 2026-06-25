import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class UserAvatarWidget extends StatelessWidget {
  final double redius;

  const UserAvatarWidget({super.key, required this.redius});

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.read<ProfileProvider>();
    return CircleAvatar(
      foregroundImage: profileProvider.showUserImage(),
      radius: redius.r,
    );
  }
}
