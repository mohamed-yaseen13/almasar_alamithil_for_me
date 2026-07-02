import 'dart:async';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/helper_function.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/prefs.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

extension OtpOperations on OtpProvider {
  void startTimer() {
    counter = 60;
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (e) {
      if (timer?.isActive ?? false) {
        try {
          counter--;
          rebuild();
        } catch (error) {
          debugPrint("$error");
        }
      }
      if (counter == 0) {
        e.cancel();
      }
    });
    rebuild();
  }

  void reset() {
    counter = 60;
    otpController.clear();
  }

  void setPhone(String phone) {
    this.phone = phone;
  }

  void submitOtpForm() {
    if (formKey.currentState!.validate()) {
      checkCode();
    }
  }

  Future<void> checkCode() async {
    // Map<String, dynamic> data = {};
    // data["code"] = otpController.text.trim();
    // data["hashed_code"] = hashedCode;
    // data['login'] = 1;
    // data["token"] = await FirebaseMessaging.instance.getToken() ?? "123";
    // data["phone"] = phone;
    loading();
    await delay(300);
    // final response = await authUseCases.checkCode(data);
    navPopLoading();
    sharedPreferences.setString('token', '123');
    if (isOrder) {
      navPop();
    } else {
      Constants.globalContext().read<ProfileProvider>().goTo();
    }

    // response.fold(
    //   (l) {
    //     showToast(l.message!);
    //   },
    //   (r) {
    //     Constants.globalContext().read<ProfileProvider>().successLogin(
    //       userEntity: r,
    //     );
    //   },
    // );
  }

  // void sendOtpCode() async {
  //   Map<String, dynamic> data = {};
  //   data['phone'] = phone;
  //   var response = await authUseCases.sendOtpCode(data);
  //   response.fold(
  //     (l) {
  //       showToast(l.message ?? "");
  //     },
  //     (r) {
  //       hashedCode = r;
  //     },
  //   );
  // }

  void resend() {
    if (counter == 0) {
      // sendOtpCode();
      startTimer();
      otpController.clear();
    }
  }

  void initOtp(String phone) {
    reset();
    setPhone(phone);
    startTimer();
    // sendOtpCode();
  }
}
