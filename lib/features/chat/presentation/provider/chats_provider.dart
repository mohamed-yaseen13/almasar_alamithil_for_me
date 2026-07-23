import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../../../../core/dialog/snack_bar.dart';
import '../../../../core/helper_function/navigation.dart';
import '../../../../core/models/pagination_class.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/chat_entity.dart';
import '../../domain/use_cases/chat_usecases.dart';
import '../pages/chats_page.dart';

class ChatsProvider extends ChangeNotifier implements PaginationClass {
  final ChatUseCases chatUseCases;
  ChatsProvider(this.chatUseCases);

  List<ChatEntity>? chats;

  @override
  int pageIndex = 1;
  void clear() {
    chats = null;
    paginationStarted = false;
    paginationFinished = false;
    pageIndex = 1;
  }

  Future getChats() async {
    Map<String, dynamic> data = {};
    data['page'] = pageIndex;
    Either<DioException, List<ChatEntity>> value = await ChatUseCases(
      sl(),
    ).getChats(data);
    value.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        pageIndex++;
        chats ??= [];
        chats?.addAll(r);
        if (r.isEmpty) {
          paginationFinished = true;
        }
      },
    );
    paginationStarted = false;
    notifyListeners();
  }

  void goToChatPage() {
    refresh();
    navP(ChatsPage());
  }

  void refresh() {
    clear();
    getChats();
    notifyListeners();
  }

  @override
  bool paginationFinished = false;

  @override
  bool paginationStarted = false;

  @override
  void pagination() {
    controller.addListener(() async {
      if (controller.position.atEdge && controller.position.pixels > 50) {
        if (!paginationFinished &&
            !paginationStarted &&
            chats != null &&
            chats!.isNotEmpty) {
          paginationStarted = true;
          notifyListeners();
          await getChats();
        }
      }
    });
  }

  @override
  ScrollController controller = ScrollController();
}
