import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/questions/domain/entities/faq_entity.dart';
import 'package:almasar_alamithil/features/questions/presentation/pages/questions_page.dart';
import 'package:flutter/material.dart';
import '../../../../core/dialog/snack_bar.dart';
import '../../domain/entities/faq_category_entity.dart';
import '../../domain/usecases/faq_category_use_cases.dart';

class FaqCategoriesProvider extends ChangeNotifier {
  List<FaqCategoryEntity>? data;

  Map<dynamic, dynamic>? inputs;

  bool isError = false;

  final FaqCategoryUseCases useCase;
  FaqCategoriesProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getFaqCategories();
    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        data ??= [];
        data!.addAll(r);
        if(data!.isNotEmpty){
          onSelect(data!.first);
        }
      },
    );
    notifyListeners();
  }

  void goToPage([Map<String, dynamic>? inputs]) {
    questions = [];
    refresh();
    navP(QuestionsPage());
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }

  void showAnswer(FaqEntity question) {
    question.isExpanded = !question.isExpanded;
    notifyListeners();
  }

  List<FaqEntity> questions = [];

  FaqCategoryEntity? selectedEntity;

  Future<dynamic> onSelect(FaqCategoryEntity entity) async {
    selectedEntity = entity;
    questions = entity.faq;
    for (var q in questions) {
      q.isExpanded = false;
    }
    notifyListeners();
  }
}
