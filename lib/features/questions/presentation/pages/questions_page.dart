import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/features/questions/presentation/widgets/questions_cards_list_widget.dart';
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
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 24.h),
              QuestionsCardsListWidget(),
              SizedBox(height: 18.h),
              QuestionsListWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
