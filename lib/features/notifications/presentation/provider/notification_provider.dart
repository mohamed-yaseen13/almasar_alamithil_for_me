import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../../../../core/dialog/snack_bar.dart';
import '../../../../core/helper_function/navigation.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/use_cases/notification_usecaese.dart';
import '../pages/notification_page.dart';

class NotificationProvider extends ChangeNotifier {
  List<NotificationEntity>? notifications;

  final NotificationUseCases notificationUseCases;
  NotificationProvider(this.notificationUseCases) {
    pagination();
  }

  int pageIndex = 1;
  void clear() {
    notifications = null;
    paginationStarted = false;
    paginationFinished = false;
    pageIndex = 1;
    notifyListeners();
  }

  Future getNotifications() async {
    Map<String, dynamic> data = {};
    data['pages'] = pageIndex;
    Either<DioException, List<NotificationEntity>> value =
        await notificationUseCases.getNotifications(data);
    value.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        pageIndex++;
        notifications ??= [];
        notifications?.addAll(r);

        if (r.isEmpty) {
          paginationFinished = true;
          notifyListeners();
        }
      },
    );
    paginationStarted = false;
    notifyListeners();
  }

  Future refresh() async {
    clear();
    getNotifications();
  }

  bool paginationFinished = false;

  bool paginationStarted = false;
  ScrollController controller = ScrollController();
  void pagination() {
    controller.addListener(() async {
      if (controller.position.atEdge && controller.position.pixels > 50) {
        if (!paginationFinished &&
            !paginationStarted &&
            notifications != null &&
            notifications!.isNotEmpty) {
          paginationStarted = true;
          notifyListeners();
          await getNotifications();
        }
      }
    });
  }

  void goToNotificationPage() {
    refresh();
    navP(NotificationPage());
  }
}
