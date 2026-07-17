import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/questions/domain/entities/faq_entity.dart';
import 'package:almasar_alamithil/features/questions/presentation/providers/faq_categories_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class QuestionWidget extends StatelessWidget {
  final FaqEntity question;

  const QuestionWidget({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    final questoinProvider = context.read<FaqCategoriesProvider>();

    return GestureDetector(
      onTap: () {
        questoinProvider.showAnswer(question);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: Color(0xFFD9D9D9)),
        ),
        child: ExpansionTile(
          initiallyExpanded: question.isExpanded,
          onExpansionChanged: (value) {
            questoinProvider.showAnswer(question);
          },
          childrenPadding: EdgeInsetsDirectional.only(
            end: 16.w,
            start: 16.w,
            bottom: 16.h,
          ),
          trailing: Icon(
            question.isExpanded ? Icons.remove : Icons.add,
            size: 18.sp,
            color: context.colors.primary,
          ),
          title: Text(
            LanguageProvider.translate('question', question.question),
            style: context.text.titleMedium!.copyWith(fontSize: 14.sp),
          ),
          children: [
            Text(
              LanguageProvider.translate('question', question.answer),
              style: context.text.bodyMedium!.copyWith(
                color: Color(0xFF757575),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
