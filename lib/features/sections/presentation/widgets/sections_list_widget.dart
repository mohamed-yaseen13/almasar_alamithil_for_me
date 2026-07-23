import 'package:almasar_alamithil/features/sections/presentation/providers/section_provider.dart';
import 'package:almasar_alamithil/features/sections/presentation/widgets/section_cars_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SectionsListWidget extends StatelessWidget {
  const SectionsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SectionProvider>();

    return Builder(
      builder: (context) {
        if (provider.data == null) {
          return Center(child: CircularProgressIndicator());
        } else if (provider.data!.isEmpty) {
          return SizedBox();
        } else {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(provider.data!.length, (index) {
              return Padding(
                padding: EdgeInsetsGeometry.symmetric(vertical: 12.h),
                child: SectionCarsListWidget(section: provider.data![index]),
              );
            }),
          );
        }
      },
    );
  }
}
