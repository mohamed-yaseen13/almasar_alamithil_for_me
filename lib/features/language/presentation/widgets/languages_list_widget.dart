import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/widgets/language_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LanguagesListWidget extends StatelessWidget {
  const LanguagesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final languages = context.read<LanguageProvider>().langs;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Column(
        children: List.generate(languages.length, (index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: LanguageWidget(entity: languages[index]),
          );
        }),
      ),
    );
  }
}
