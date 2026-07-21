import 'package:almasar_alamithil/core/theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/questions/domain/entities/faq_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionWidget extends StatefulWidget {
  final FaqEntity question;

  const QuestionWidget({super.key, required this.question});

  @override
  State<QuestionWidget> createState() => _QuestionWidgetState();
}

class _QuestionWidgetState extends State<QuestionWidget> {
  final ExpansibleController controller = ExpansibleController();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (controller.isExpanded) {
          controller.collapse();
        } else {
          controller.expand();
        }
        setState(() {});
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: Color(0xFFD9D9D9)),
        ),
        child: ExpansionTile(
          controller: controller,

          initiallyExpanded: false,

          onExpansionChanged: (value) {
            setState(() {});
          },
          childrenPadding: EdgeInsetsDirectional.only(
            end: 16.w,
            start: 16.w,
            bottom: 16.h,
          ),
          trailing: Icon(
            controller.isExpanded ? Icons.remove : Icons.add,
            size: 18.sp,
            color: context.colors.primary,
          ),
          title: Text(
            LanguageProvider.translate('question', widget.question.question),
            style: context.text.titleMedium!.copyWith(fontSize: 14.sp),
          ),
          children: [
            Text(
              LanguageProvider.translate('question', widget.question.answer),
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
