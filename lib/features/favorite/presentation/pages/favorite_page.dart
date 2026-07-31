import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_lotties.dart';
import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/loading_animation_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/default/car_widget.dart';
import 'package:almasar_alamithil/features/favorite/presentation/providers/favorite_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FavoriteProvider>();

    return Scaffold(
      appBar: AppBarWidget(title: 'favorites'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: RefreshIndicator(
          onRefresh: ()async{
            provider.refresh();
          },
          child: Builder(
            builder: (context) {
              if (provider.data == null) {
                return Center(child: LoadingAnimationWidget(gif: AppLottie.loading));
              } else if (provider.data!.isEmpty) {
                return Center(
                  child: Text(
                    LanguageProvider.translate('car', 'no_favorite'),
                    style: context.text.titleMedium!.copyWith(
                      color: context.colors.primary,
                    ),
                  ),
                );
              } else {
                return SingleChildScrollView(
                  controller: provider.controller,
                  physics: AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 24.h),
                      Wrap(
                        spacing: 12.w,
                        runSpacing: 18.h,
                        children: List.generate(provider.data!.length, (index) {
                          return CarWidget(car: provider.data![index]);
                        }),
                      ),
                    ],
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
