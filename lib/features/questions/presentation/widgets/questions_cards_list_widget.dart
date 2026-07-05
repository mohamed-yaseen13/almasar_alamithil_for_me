import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/providers/question_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/widgets/question_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class QuestionsCardsListWidget extends StatelessWidget {
  const QuestionsCardsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final questionProvider = context.read<QuestionProvider>();

    return Column(
      children: [
        Text(
          LanguageProvider.translate('question', 'help'),
          style: context.text.titleMedium,
        ),
        SizedBox(height: 12.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(questionProvider.questionsCards.length, (
              index,
            ) {
              return Padding(
                padding: EdgeInsetsDirectional.only(end: 12.w),
                child: QuestionCardWidget(
                  questionCard: questionProvider.questionsCards[index],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
