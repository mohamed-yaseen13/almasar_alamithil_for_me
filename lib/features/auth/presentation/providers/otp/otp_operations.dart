import 'dart:async';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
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
    Map<String, dynamic> data = {};
    data["otp"] = otpController.text.trim();
    data["token"] = await FirebaseMessaging.instance.getToken() ?? '123';
    data["phone"] = phone;

    // if (isOrder) {
    //   data['name'] = Constants.globalContext()
    //       .read<ProfileProvider>()
    //       .userInputs
    //       .firstWhere((e) => e.key == 'name')
    //       .controller
    //       .text;
    // }

    loading();
    final response = await authUseCases.checkCode(data);
    navPopLoading();
    response.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        Constants.globalContext().read<ProfileProvider>().successLogin(
          userEntity: r,
          isOrder: isOrder,
        );
      },
    );
  }

  void sendOtpCode() async {
    Map<String, dynamic> data = {};
    data['phone'] = phone;

    var response = await authUseCases.sendOtpCode(data);
    response.fold(
      (l) {
        showToast(l.message ?? "");
      },
      (r) {
        return;
      },
    );
  }

  void resend() {
    if (counter == 0) {
      sendOtpCode();
      startTimer();
      otpController.clear();
    }
  }

  void initOtp(String phone) {
    reset();
    setPhone(phone);
    startTimer();
    sendOtpCode();
  }
}
