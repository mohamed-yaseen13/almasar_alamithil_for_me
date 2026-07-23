// ignore_for_file: avoid_print

import 'dart:convert';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:provider/provider.dart';
import '../../features/chat/presentation/provider/message_provider.dart';
import '../../features/tickets/presentation/provider/ticket_message_provider.dart';
import '../constants/constants.dart';
import '../models/local_notifications.dart';
import 'convert.dart';

Future notificationsFirebase() async {
  FirebaseMessaging.onMessage.listen((event) async {
    if (event.notification != null) {
      appNotifications(
        event.notification!,
        payload: event.data,
        fromWhereClicked: 1,
      );
    }
  });

  FirebaseMessaging.onMessageOpenedApp.listen((event) async {
    if (event.notification != null) {
      appNotifications(
        event.notification!,
        click: true,
        fromWhereClicked: 2,
        payload: event.data,
      );
    }
  });
  NotificationSettings settings = await FirebaseMessaging.instance
      .requestPermission(
        sound: true,
        badge: false,
        alert: true,
        criticalAlert: true,
        provisional: true,
      );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
  } else {}
}

void appNotifications(
  RemoteNotification data2, {
  bool click = false,
  bool start = false,
  Map? payload,
  required int fromWhereClicked,
}) async {
  bool showNotificationLocal = true;

  if (payload!.containsKey('message_type_')) {
    print('start_noti1');
    if (payload['message_type_'] == "chat") {
      print('start_noti2');
      try {
        Map message = jsonDecode(payload['data_']);

        // MessageModel messageModel = MessageModel.fromJson(message);
        MessageProvider messageProvider = Provider.of(
          Constants.globalContext(),
          listen: false,
        );
        bool check = messageProvider.checkMessageOfThisChat(
          convertStringToInt(message['chat_id']),
        );
        print('start_not3');
        if (check) {
          // messageProvider.addOneMessage(messageModel);
          showNotificationLocal = false;
        }
        // if (!check) {
        //   if (messageProvider.chatEntity == null) {
        //     messageProvider.goToMessagePage();
        //   } else {
        //     messageProvider.getMessages();
        //   }
        // }
      } catch (e) {
        print(e);
      }
      print('start_not4');
    } else if (payload['message_type_'] == "reservation") {
      print('start_noti5');
      int orderId = convertStringToInt(jsonDecode(payload['data_']));
      OrderDetailsProvider orderDetailsProvider = Provider.of(
        Constants.globalContext(),
        listen: false,
      );
      if (orderDetailsProvider.data?.id == orderId) {
        orderDetailsProvider.refresh();
      }
      // if (orderDetailsProvider.ordersDetails == null) {
      //   orderDetailsProvider.getOrderDetailsData(id: orderId);
      //   orderDetailsProvider.goToSecOrderDetails();
      // }
      print('start_noti6');
    } else if (payload['message_type_'] == "ticket") {
      Map message = jsonDecode(payload['data_']);
      TicketMessageProvider messageProvider = Provider.of(
        Constants.globalContext(),
        listen: false,
      );
      bool check = messageProvider.checkMessageOfThisChat(
        convertStringToInt(message['ticket_id']),
      );
      if (check) {
        showNotificationLocal = false;
      }
    } else if (payload['message_type_'] == "ticket_status") {
      int id = convertStringToInt(jsonDecode(payload['data_']));
      TicketMessageProvider messageProvider = Provider.of(
        Constants.globalContext(),
        listen: false,
      );
      await messageProvider.getTicketDetails(id: id, fromNoti: true);
    }
  }

  if (click && fromWhereClicked == 2) {
    clickNoti(jsonEncode(payload));
    NotificationLocalClass.notificationsPlugin.cancelAll();
  }
  if (showNotificationLocal && !click) {
    NotificationLocalClass.showNoti(
      title: data2.title ?? "",
      body: data2.body ?? "",
      payload: jsonEncode(payload),
    );
  }
}
