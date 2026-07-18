import 'package:almasar_alamithil/features/notifications/presentation/widgets/notification_bell_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/welcome_user_widget.dart';
import 'package:flutter/material.dart';

class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [WelcomeUserWidget(), NotificationBellWidget()],
    );
  }
}
