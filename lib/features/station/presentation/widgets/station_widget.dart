import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class StationWidget extends StatelessWidget {
  final StationEntity entity;
  final VoidCallback? onTap;
  final bool isSelected;

  const StationWidget({
    super.key,
    required this.entity,
    this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 84.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected
                ? context.colors.primary.withAlpha(50)
                : Colors.transparent,
            width: 2.w,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ...[
                Container(
                  width: 48.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: context.colors.primary.withAlpha(25),
                  ),
                  child: Center(
                    child: SvgWidget(
                      svg: context.read<StationProvider>().isAirport
                          ? AppImages.planeIcon
                          : AppImages.stationIcon,
                      width: 20.w,
                      height: 20.h,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      LanguageProvider.translate('home', entity.name),
                      style: context.text.titleMedium,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ),
              ],
              SizedBox(width: 5.w,),
              isSelected
                  ? SvgWidget(svg: AppImages.stationSelectedIcon)
                  : Icon(Icons.arrow_forward_ios_rounded, size: 12.sp),
            ],
          ),
        ),
      ),
    );
  }
}
