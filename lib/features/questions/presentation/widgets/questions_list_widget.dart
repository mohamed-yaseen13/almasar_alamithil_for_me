import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/providers/question_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/widgets/question_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class QuestionsListWidget extends StatelessWidget {
  const QuestionsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final questoinProvider = context.watch<QuestionProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('question', 'questions'),
          style: context.text.titleMedium,
        ),
        SizedBox(height: 12.h),
        ...List.generate(questoinProvider.questions.length, (index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: QuestionWidget(question: questoinProvider.questions[index]),
          );
        }),
      ],
    );
  }
}
