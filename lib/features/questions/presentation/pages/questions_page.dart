import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/features/questions/presentation/widgets/faq_categories_list_widget.dart';
import 'package:almasar_alamithil/features/questions/presentation/widgets/questions_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionsPage extends StatelessWidget {
  const QuestionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'questions'),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 18.w,
        ).add(EdgeInsetsGeometry.only(top: 24.h)),
        child: SingleChildScrollView(
          child: Column(
            spacing: 24.h,
            children: [FaqCategoriesListWidget(), QuestionsListWidget()],
          ),
        ),
      ),
    );
  }
}
