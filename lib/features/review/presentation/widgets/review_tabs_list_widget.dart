import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/widgets/review_tab_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ReviewTabsListWidget extends StatelessWidget {
  const ReviewTabsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = context.watch<ReviewProvider>().tabs;
    return Row(
      children: List.generate(tabs.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: ReviewTabWidget(entity: tabs[index]),
        );
      }),
    );
  }
}
