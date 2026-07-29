import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/dialog/snack_bar.dart';
import '../../../../core/helper_function/navigation.dart';
import '../../core/constants/app_images.dart';
import '../../core/dialog/success_dialog.dart';
import '../language/presentation/provider/language_provider.dart';
import 'background_provider.dart';

class RequestPermissionPage extends StatelessWidget {
  const RequestPermissionPage({super.key, required this.fromSplash});
  final bool fromSplash;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 0.05.sw),
        child: SizedBox(
          width: 1.sw,
          height: 1.sh,
          child: Column(
            children: [
              SizedBox(height: 0.10.sh),
              Image.asset(
                AppImages.locationWorld,
                width: Constants.isTablet ? 0.05.sw : 0.20.sw,
                height: Constants.isTablet ? 0.05.sw : 0.20.sw,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 0.02.sh),
              Text(
                LanguageProvider.translate('location', 'use_location_title'),
                style:
                    textTheme.titleLarge?.copyWith(fontSize: 18.sp) ??
                    TextStyle(fontSize: 18.sp, color: colorScheme.onSurface),
              ),
              SizedBox(height: 0.02.sh),
              Text(
                LanguageProvider.translate('location', 'use_location_title2'),
                style:
                    textTheme.bodyMedium?.copyWith(fontSize: 16.sp) ??
                    TextStyle(fontSize: 16.sp, color: colorScheme.onSurface),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 0.02.sh),
              Text(
                LanguageProvider.translate('location', 'use_location_title3'),
                style:
                    textTheme.bodyMedium?.copyWith(fontSize: 16.sp) ??
                    TextStyle(fontSize: 16.sp, color: colorScheme.onSurface),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 0.02.sh),
              // Image.asset('assets/images/no_address.png',width: Constants.isTablet?30.w:null,height: Constants.isTablet?30.w:null,fit: BoxFit.contain,),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {
                      showToast(
                        LanguageProvider.translate(
                          'validation',
                          'must_open_gps',
                        ),
                      );
                      navPop();
                    },
                    child: Text(
                      LanguageProvider.translate('buttons', 'refuse'),
                      style: TextStyle(
                        fontSize: 18.sp,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      requestAlwaysLocation(context);
                    },
                    child: Text(
                      LanguageProvider.translate('buttons', 'accept'),
                      style: TextStyle(
                        fontSize: 18.sp,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 0.05.sh),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> requestAlwaysLocation(BuildContext context) async {
  final main = Provider.of<BackgroundProvider>(context, listen: false);

  // 1️⃣ Check current permission
  LocationPermission permission = await Geolocator.checkPermission();
  // print(permission);
  // Already granted Always
  if (permission == LocationPermission.always) {
    _onSuccess(main);
    return;
  }

  // 2️⃣ Request WhenInUse if needed
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied) {
      showToast(LanguageProvider.translate('validation', 'always_open_gps'));
      return;
    }
  }

  // 3️⃣ If allowed WhileInUse → trigger real location usage
  // if (permission == LocationPermission.whileInUse) {
  //   try {
  //     await Geolocator.getCurrentPosition();
  //   } catch (_) {}
  // }

  // 4️⃣ Re-check permission (iOS may upgrade silently)
  permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.always) {
    _onSuccess(main);
    return;
  }

  // 5️⃣ iOS requires manual upgrade
  await Geolocator.openAppSettings();
  showToast(LanguageProvider.translate('validation', 'always_open_gps'));
  navPop();
}

void _onSuccess(BackgroundProvider main) {
  successDialog(
    msg: "location_activated",
    millSec: 4000,
    then: () {
      main.startBackGround();
      navPop();
    },
  );
}
