import 'package:almasar_alamithil/core/Theme/app_color.dart';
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
    final driverProvider = context.read<DriverProfileProvider>();

    return Container(
      width: redius.r * 2,
      height: redius.r * 2,
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(
          color: Colors.grey,
          width: 1,
        ),
      ),
      child: ClipOval(
        child: Image(
          image: LoginProvider.isUserType
              ? (isUpdate
              ? profileProvider.showUserImage()
              : profileProvider.showAvataImage())
              : driverProvider.showAvataImage(),
          fit: LoginProvider.isUserType
              ? (isUpdate
              ? profileProvider.fit()
              : profileProvider.avatarFit())
              : driverProvider.fit(),
        )
      ),
    );
  }
}
