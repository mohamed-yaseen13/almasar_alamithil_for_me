import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/questions/domain/entities/question_card_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionCardWidget extends StatelessWidget {
  final QuestionCardEntity questionCard;

  const QuestionCardWidget({super.key, required this.questionCard});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium;
    return GestureDetector(
      onTap: () {
        questionCard.onTap();
      },
      child: Container(
        width: 115.w,
        height: 115.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: questionCard.color,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgWidget(svg: questionCard.icon),
              SizedBox(height: 8.h),
              Text(
                LanguageProvider.translate('question', 'about'),
                style: style!.copyWith(color: Color(0xFF616161)),
              ),
              SizedBox(height: 4.h),
              Text(
                LanguageProvider.translate('question', questionCard.name),
                style: style.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
