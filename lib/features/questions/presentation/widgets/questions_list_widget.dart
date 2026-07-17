import 'package:almasar_alamithil/features/questions/presentation/providers/faq_categories_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/widgets/question_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class QuestionsListWidget extends StatelessWidget {
  const QuestionsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final questions = context.watch<FaqCategoriesProvider>().questions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(questions.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: QuestionWidget(question: questions[index]),
        );
      }),
    );
  }
}
