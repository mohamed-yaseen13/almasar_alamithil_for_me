import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/core/widgets/whatsapp_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class NavView extends StatelessWidget {
  const NavView({super.key});

  @override
  Widget build(BuildContext context) {
    final navBarProvider = context.watch<NavBarProvider>();
    final List<NavItemEntity> items = navBarProvider.navItems;

    return Scaffold(
      body: items[navBarProvider.currentIndex].page,
      bottomNavigationBar: Container(
        height: 75.h,
        decoration: BoxDecoration(color: Colors.white),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(items.length, (index) {
            final item = items[index];
            final isActive = navBarProvider.currentIndex == index;
            return InkWell(
              onTap: () => navBarProvider.setIndex(index),
              highlightColor: Colors.transparent,
              splashColor: Colors.transparent,
              child: Padding(
                padding: EdgeInsets.only(bottom: 2.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgWidget(
                      svg: item.icon,
                      color: isActive ? context.colors.primary : Colors.grey,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      LanguageProvider.translate("nav_bar", item.title),
                      style: context.text.bodySmall!.copyWith(
                        fontWeight: FontWeight.w500,
                        color: isActive ? context.colors.primary : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
      floatingActionButton: WhatsappWidget(),
    );
  }
}
