import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:provider/provider.dart';
import '../helper_function/navigation.dart';
import 'custom_alert_dialog.dart';

void showGuestDialog() {
  customAlertDialog(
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
