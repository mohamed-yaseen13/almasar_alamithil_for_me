import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/questions/presentation/providers/faq_categories_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/widgets/faq_category_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_lotties.dart';
import '../../../../core/widgets/loading_animation_widget.dart';

class FaqCategoriesListWidget extends StatelessWidget {
  const FaqCategoriesListWidget({super.key});

  static const List<Color> _colors = [
    Color(0xFFDFF1FF),
    Color(0xFFE8FFEB),
    Color(0xFFFFECEF),
  ];

  static const List<String> _icons = [
    AppImages.cancelOrderIcon,
    AppImages.deliveryPeriodIcon,
    AppImages.paymentMethodsIcon,
  ];

  String _iconForCategory(String name, int index) {
    if (name == 'الدفع') {
      return AppImages.paymentMethodsIcon;
    }
    return _icons[index % _icons.length];
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FaqCategoriesProvider>();
    if (provider.data == null) {
      return Center(child: LoadingAnimationWidget(gif: AppLottie.loading));
    }
    if (provider.data!.isEmpty) {
      return SizedBox();
    }
    return Column(
      spacing: 24.h,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(provider.data!.length, (index) {
              final faq = provider.data![index];
              final color = _colors[index % _colors.length];
              final icon = _iconForCategory(faq.name, index);
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: FaqCategoryWidget(entity: faq, color: color, icon: icon),
              );
            }),
          ),
        ),
      ],
    );
  }
}
