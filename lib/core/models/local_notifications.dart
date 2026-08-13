import 'dart:convert';

import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:provider/provider.dart';
import '../../features/chat/presentation/provider/message_provider.dart';
import '../../features/order/presentation/providers/order_details/order_details_provider.dart';
import '../../features/tickets/presentation/provider/ticket_message_provider.dart';
import '../../features/tickets/presentation/provider/tickets_provider.dart';
import '../../main.dart';
import '../constants/constants.dart';
import '../helper_function/convert.dart';
import '../helper_function/helper_function.dart';

class NotificationLocalClass {
  static final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static Future notificationDet() async {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'test',
        'c_name',
        importance: Importance.max,
        priority: Priority.high,
        showWhen: false,
        playSound: true,
        channelShowBadge: true,
        channelDescription: 'c_des',
      ),
      iOS: DarwinNotificationDetails(),
    );
  }

  static Future showNoti({
    int? id,
    required String title,
    required String body,
    required String payload,
  }) async {
    try {
      notificationsPlugin.show(
        id ?? DateTime.now().millisecond,
        title,
        body,
        await notificationDet(),
        payload: payload,
      );
      delay(2500).then((value) => notificationsPlugin.cancelAll());
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  static Future init({bool initScheduled = false}) async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        requestSoundPermission: true,
        requestBadgePermission: true,
        requestAlertPermission: true,
        defaultPresentBadge: true,
        // onDidReceiveLocalNotification: (id,title,body,pay)async{
        //
        //   clickNoti(pay!);
        //
        // }
      ),
    );
    await notificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (pay) async {
        clickNoti(pay.payload!);
      },
      onDidReceiveBackgroundNotificationResponse:
          localMessagingBackgroundHandler,
    );
  }
}

void clickNoti(String pay) async {
  Map payload = jsonDecode(pay);
  if (ProfileProvider.isLogin) {
    if (payload.containsKey('message_type_')) {
      TicketsProvider ticketsProvider = Provider.of(Constants.globalContext(), listen: false);
      if (payload['message_type_'] == "chat") {
        Map message = jsonDecode(payload['data_']);
        MessageProvider messageProvider =
            Provider.of(Constants.globalContext(), listen: false);
        bool check = messageProvider
            .checkMessageOfThisChat(convertStringToInt(message['chat_id']));
        if (!check) {
          Map<String,dynamic> apiData  = {'reservation_id':message['reservation_id']};
          if (messageProvider.chatEntity == null) {
            messageProvider.goToMessagePage( data: apiData);
          } else {
            messageProvider.refresh( apiData: apiData);
          }
        }
      } else if (payload['message_type_'] == "reservation") {
        int orderId = convertStringToInt(jsonDecode(payload['data_']));
        OrderDetailsProvider orderDetailsProvider =
            Provider.of(Constants.globalContext(), listen: false);
        if (orderDetailsProvider.data != null &&
            orderDetailsProvider.data!.id != orderId) {
          orderDetailsProvider.inputs = {'reservation_id':orderId};
          orderDetailsProvider.refresh();
        }
        if (orderDetailsProvider.data == null) {
          orderDetailsProvider.goToPage({'reservation_id':orderId});
        }
      } else if (payload['message_type_'] == "ticket") {
        Map message = jsonDecode(payload['data_']);
        TicketMessageProvider messageProvider =
            Provider.of(Constants.globalContext(), listen: false);
        if (ticketsProvider.tickets == null) {
          ticketsProvider.goToTicketsPage();
          messageProvider.getTicketDetails(id: message['ticket_id']);
        } else {
          messageProvider.getTicketDetails(id: message['ticket_id']);
        }
      } else if (payload['message_type_'] == "ticket_status") {
        int id = convertStringToInt(jsonDecode(payload['data_']));
        TicketMessageProvider messageProvider =
            Provider.of(Constants.globalContext(), listen: false);
        if (ticketsProvider.tickets == null) {
          ticketsProvider.goToTicketsPage();
          messageProvider.getTicketDetails(id: id);
        } else {
          messageProvider.getTicketDetails(id: id);
        }
      }
    }
  }
}
