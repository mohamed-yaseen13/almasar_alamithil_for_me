import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/favorite/presentation/providers/favorite_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool isThereActions;
  final CarEntity? car;

  const AppBarWidget({
    super.key,
    required this.title,
    this.isThereActions = false,
    this.car,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FavoriteProvider>();

    return Padding(
      padding: EdgeInsetsDirectional.only(top: 24.h),
      child: AppBar(
        centerTitle: true,
        title: Text(
          LanguageProvider.translate('app_bar', title),
          style: context.text.headlineLarge!.copyWith(fontSize: 20.sp),
        ),
        // for car app bar
        actions: isThereActions
            ? [
                InkWell(
                  onTap: () {
                    provider.toggleFavorite(car!);
                  },
                  child: Icon(
                    provider.favoriteIds.contains(car!.id)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: provider.favoriteIds.contains(car!.id)
                        ? Colors.red
                        : Colors.black,
                    size: 24.sp,
                  ),
                ),
                SizedBox(width: 24.w),
              ]
            : [],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
