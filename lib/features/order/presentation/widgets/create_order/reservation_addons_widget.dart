import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/checkbox_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_inputs_operations.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ReservationAddonsWidget extends StatelessWidget {
  const ReservationAddonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final order = context.watch<CreateOrderProvider>();
    final settings = context.watch<SettingsProvider>().data!;
    final carType = context.read<CarDetailsProvider>().data!.type;
    final unitKey = carType == 'month' ? 'per_month' : 'per_day';

    return Column(
      children: [
        _AddonRow(
          labelKey: 'open_kilometer',
          checked: order.openKilometer,
          price: settings.openKilometerPrice,
          unitKey: unitKey,
          onChanged: order.toggleOpenKilometer,
        ),
        Divider(color: const Color(0xFFEDEDF3)),
        _AddonRow(
          labelKey: 'child_seat',
          checked: order.childSeat,
          price: settings.childSeatPrice,
          unitKey: unitKey,
          onChanged: order.toggleChildSeat,
        ),
      ],
    );
  }
}

class _AddonRow extends StatelessWidget {
  final String labelKey;
  final bool checked;
  final num price;
  final String unitKey;
  final Future<void> Function() onChanged;

  const _AddonRow({
    required this.labelKey,
    required this.checked,
    required this.price,
    required this.unitKey,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      child: Row(
        children: [
          CheckBoxWidget(check: checked, onChange: (_) => onChanged()),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              LanguageProvider.translate('car', labelKey),
              style: context.text.bodyMedium,
            ),
          ),
          Text(
            '${price.toStringAsFixed(2)} ${LanguageProvider.translate('car', 'currency')} / ${LanguageProvider.translate('car', unitKey)}',
            style: context.text.bodySmall!.copyWith(
              color: context.colors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
