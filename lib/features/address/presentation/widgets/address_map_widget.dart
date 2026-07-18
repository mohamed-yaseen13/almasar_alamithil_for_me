import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/read_only_map_widget.dart';
import 'package:almasar_alamithil/core/widgets/validation_widget.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_map_operations.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddressMapWidget extends StatelessWidget {
  const AddressMapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AddressProvider>();
    final hasLocation = provider.selectedLocation != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => provider.goToMapPage(context),
          child: Container(
            height: 160.h,
            decoration: BoxDecoration(
              color: context.colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: hasLocation
                    ? Colors.transparent
                    : context.colors.outlineVariant,
              ),
              boxShadow: hasLocation
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: hasLocation
                ? Stack(
                    children: [
                      ReadOnlyMapWidget(
                        lat: provider.selectedLocation!.latitude,
                        lng: provider.selectedLocation!.longitude,
                        height: 160.h,
                        borderRadius: 16.r,
                        onCreateMap: provider.onMapCreate,
                      ),
                      Positioned.fill(
                        child: Container(color: Colors.transparent),
                      ),
                    ],
                  )
                : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.map_outlined,
                          size: 40.sp,
                          color: context.colors.primary.withValues(alpha: 0.6),
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '*',
                              style: TextStyle(
                                color: context.colors.error,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              LanguageProvider.translate(
                                'address',
                                'tap_to_select_location',
                              ),
                              style: context.text.bodySmall?.copyWith(
                                color: context.colors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
          ),
        ),
        ValidationWidget(
          conditions: [
            {
              'value': provider.selectedLocation == null,
              'text': LanguageProvider.translate(
                'validation',
                'address_required',
              ),
            },
          ],
        ),
      ],
    );
  }
}
