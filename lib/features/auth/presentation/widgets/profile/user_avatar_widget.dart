import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_inputs_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_operations.dart';
import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_provider.dart';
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
    final loginProvider = context.read<LoginProvider>();
    final driverProvider = context.read<DriverProfileProvider>();

    return CircleAvatar(
      foregroundImage: loginProvider.isUser
          ? (isUpdate
                ? profileProvider.showUserImage()
                : profileProvider.showAvataImage())
          : driverProvider.showAvataImage(),
      radius: redius.r,
      backgroundColor: Colors.white,
    );
  }
}
