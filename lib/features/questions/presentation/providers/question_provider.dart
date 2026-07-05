import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/questions/domain/entities/question_card_entity.dart';
import 'package:almasar_alamithil/features/questions/domain/entities/question_entity.dart';
import 'package:almasar_alamithil/features/questions/presentation/pages/questions_page.dart';
import 'package:flutter/material.dart';

class QuestionProvider extends ChangeNotifier {
  List<QuestionEntity> questions = [
    QuestionEntity(question: 'login_question', answer: 'login_desc'),
    QuestionEntity(question: 'cancel_order_question', answer: 'login_desc'),
    QuestionEntity(question: 'order_trace_question', answer: 'login_desc'),
    QuestionEntity(question: 'select_time_question', answer: 'login_desc'),
  ];

  List<QuestionCardEntity> questionsCards = [
    QuestionCardEntity(
      color: Color(0xFFDFF1FF),
      icon: AppImages.cancelOrderIcon,
      name: 'cancel_order',
      onTap: () {},
    ),
    QuestionCardEntity(
      color: Color(0xFFE8FFEB),
      icon: AppImages.deliveryPeriodIcon,
      name: 'delivery_period',
      onTap: () {},
    ),
    QuestionCardEntity(
      color: Color(0xFFFFECEF),
      icon: AppImages.paymentMethodsIcon,
      name: 'payment_methods',
      onTap: () {},
    ),
  ];

  void showAnswer(QuestionEntity question) {
    question.isExpanded = !question.isExpanded;
    notifyListeners();
  }

  void goTo() {
    navP(QuestionsPage());
  }
}
