import 'dart:async';
import 'dart:convert';
import 'package:camera/camera.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/dialog/snack_bar.dart';
import '../../../../core/helper_function/helper_function.dart';
import '../../../../core/helper_function/image.dart';
import '../../../../core/helper_function/navigation.dart';
import '../../../../core/widgets/img_preview_widget.dart';
import '../../data/models/message_model.dart';
import '../../domain/entities/chat_entity.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/use_cases/chat_usecases.dart';
import '../pages/message_page.dart';
import 'chats_provider.dart';

class MessageProvider extends ChangeNotifier {
  ChatEntity? chatEntity;
  final ChatUseCases chatUseCases;
  MessageProvider(this.chatUseCases);

  final TextEditingController controller = TextEditingController();
  ScrollController controllerList = ScrollController();
  void stopAllControllers(String path) {
    for (var i in chatEntity?.messages ?? []) {
      if (i.type == 'audio') {
        if (i.message != path) {
          i.voiceController!.pausePlaying();
        }
      }
    }
  }

  bool checkMessageOfThisChat(int id) {
    return chatEntity?.id == id;
  }

  void scrollToBottom() async {
    try {
      controllerList.animateTo(
        controllerList.position.minScrollExtent,
        curve: Curves.linear,
        duration: const Duration(milliseconds: 100),
      );
    } catch (e) {
      return null;
    }
  }

  bool isRecording = false;
  void changeState() {
    isRecording = !isRecording;
    notifyListeners();
  }

  XFile? image;
  void selectImageChat() async {
    image = await chooseMedia<XFile>();

    if (image != null) {
      navP(
        ImagePreviewWidget(img: image, showSendButton: true, isTicket: false),
      );
    }
  }

  void clear() {
    stopAllControllers('');
    chatEntity = null;
    controller.clear();
    notifyListeners();
  }

  Future addMessage({dynamic file, required String type, int? sec}) async {
    Either<DioException, bool> response;
    Map<String, dynamic> data = {};
    // double size = 0;
    if (file != null) {
      // int fileSizeInBytes = await file.length();
      // size = fileSizeInBytes / 1024;
      data['message'] = await MultipartFile.fromFile(file.path);
    } else {
      data['message'] = controller.text;
    }

    data['chat_id'] = chatEntity!.id;
    data['type'] = type;
    data['sender'] = 'user';
    controller.clear();
    // chatEntity?.messages.insert(0,MessageModel(sender: data['sender'], message: file?.path??data['message'],
    //     date: DateTime.now(), id: 0,chatId: chatEntity!.id,type: type,isFile: true, fileSize: size,
    //     duration: sec?.toDouble()??0,voiceController: type!="audio"?null:VoiceController(
    //       audioSrc: file!.path,
    //       onComplete: () {
    //         /// do something on complete
    //       },
    //       onPause: () {
    //         /// do something on pause
    //       },
    //       onPlaying: () {
    //         stopAllControllers(file!.path);
    //       },
    //       onError: (err) {
    //         /// do something on error
    //       }, isFile: true,
    //       maxDuration: Duration(seconds: (sec??0).toInt()),
    //     ), isReadBuyer: 1, isReadUser: 1));
    notifyListeners();
    response = await chatUseCases.createMessage(data);
    response.fold((l) {
      showToast(l.message ?? "");
    }, (r) {});
    notifyListeners();
  }

  void addOneMessage(MessageEntity messageEntity) {
    chatEntity?.messages.add(messageEntity);
    notifyListeners();
  }

  Future getMessages({required Map<String, dynamic> apiData}) async {
    Map<String, dynamic> data = {};
    Either<DioException, ChatEntity> response;
    data.addAll(apiData);
    response = await chatUseCases.getChatDetails(data);
    response.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        chatEntity = r;
        ChatsProvider chatsProvider = Provider.of(
          Constants.globalContext(),
          listen: false,
        );
        int index =
            chatsProvider.chats?.indexWhere(
              (element) => element.id == chatEntity!.id,
            ) ??
            -1;
        if (index != -1) {
          chatsProvider.chats?[index].unReadCount = 0;
          chatsProvider.notifyListeners();
        }
        startSocketConnection();
        notifyListeners();
      },
    );
  }

  void refresh({required Map<String, dynamic> apiData}) {
    clear();
    getMessages(apiData: apiData);
  }

  int id = 0;
  String type = "";
  void goToMessagePage({required Map<String, dynamic> data}) {
    isInPage = true;
    refresh(apiData: data);
    navP(
      const MessagePage(),
      then: (val) {
        isInPage = false;
        clear();
        closeConnection();
      },
    );
    scrollToBottom();
  }

  void rebuild() {
    notifyListeners();
  }

  late WebSocketChannel socket;
  bool isSocketConnected = false;

  void startSocketConnection() {
    if (isSocketConnected) return;

    socket = WebSocketChannel.connect(Uri.parse(Constants.webSocketLink));
    isSocketConnected = true;
    socket.stream.listen(
      (event) {
        final data = jsonDecode(event);
        if (data["event"] == "pusher:connection_established") {
          final subscribeData = {
            "event": "pusher:subscribe",
            "data": {"channel": "chat_${chatEntity?.id}"},
          };
          socket.sink.add(jsonEncode(subscribeData));

          socketTimer = Timer.periodic(const Duration(seconds: 25), (_) {
            socket.sink.add(jsonEncode({"event": "pusher:ping"}));
          });
        }
        if (data["event"] == "pusher:ping") {
          final pongResponse = {"event": "pusher:pong"};
          socket.sink.add(jsonEncode(pongResponse));
        }

        if (data["event"] == "new_message") {
          final messageData = jsonDecode(data["data"])["message"];
          chatEntity?.messages.insert(0, MessageModel.fromJson(messageData));
          // playSuccessSound(path: 'new_message.mp4');

          notifyListeners();
        }
      },
      onError: (error) async {
        isSocketConnected = false;
        closeConnection();
        debugPrint('socket error ');
        debugPrint(error.toString());
        await delay(1000);
        if (isInPage) {
          startSocketConnection();
        }
      },
      onDone: () async {
        isSocketConnected = false;
        closeConnection();
        debugPrint('socket error ');
        await delay(1000);
        if (isInPage) {
          startSocketConnection();
        }
      },
      cancelOnError: true,
    );
  }

  bool isInPage = false;

  void closeConnection() {
    socketTimer?.cancel();
    if (isSocketConnected) {
      socket.sink.close(1000);
      isSocketConnected = false;
    }
  }

  Timer? socketTimer;
}
