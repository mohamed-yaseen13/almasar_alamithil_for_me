import 'package:provider/provider.dart';

import '../../features/auth/presentation/providers/login/login_provider.dart';
import '../../features/auth/presentation/providers/profile/profile_provider.dart';
import '../constants/app_images.dart';
import '../constants/constants.dart';
import '../helper_function/navigation.dart';
import 'custom_alert_dialog.dart';

void showGuestDialog() {
  customAlertDialog(
    // image: AppImages.logo,
    title: 'must_login',
    content: 'must_login_first',
    cancel: 'cancel',
    confirm: 'login',
    cancelTap: () {
      navPop();
    },
    confirmTap: () {
      Constants.globalContext().read<LoginProvider>().goTo();
    },
  );
}


void checkGuest(Function onTap){
  if(ProfileProvider.isLogin){
    onTap();
  }
  else{
    showGuestDialog();
  }
}