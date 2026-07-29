import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../core/dialog/snack_bar.dart';
import '../../../../../core/helper_function/loading.dart';
import '../../../../../core/widgets/button_widget.dart';
import '../../../../review/presentation/providers/review_provider.dart';
import '../../../domain/entities/order_status.dart';
import '../../widgets/order_details/order_details_bottom_nav_bar_widget.dart';

extension OrderButtonOperationProvider on OrderDetailsProvider {
  Widget get btnWidget {
    OrderEntity order = data!;
    if (LoginProvider.isUserType) {
      if ([1, 2].contains(order.status.index)) {
        return PrepareCarWidget();
      } else if (order.status == OrderStatus.inProgress) {
        return ExtendDurationWidget();
      } else if (order.status == OrderStatus.completed && order.rate == false) {
        return ButtonWidget(
          onTap: () {
            Constants.globalContext().read<ReviewProvider>().goTo(order);
          },
          text: 'review',
        );
      }
    } else {
      if ([1, 2, 3].contains(order.status.index)) {
        OrderStatus newStatus = OrderStatus.values[data!.status.index + 1];
        return ButtonWidget(
          onTap: () {
            updateReservationStatus();
          },
          text: LanguageProvider.translate(
            'order_status_next_step',
            newStatus.text,
          ),
        );
      }
    }

    return SizedBox();
  }

  void updateReservationStatus() async {
    Map<String, dynamic> apiData = {};
    apiData['reservation_id'] = data!.id;
    OrderStatus newStatus = OrderStatus.values[data!.status.index + 1];
    apiData['status'] = newStatus.text;

    loading();
    final result = await useCase.updateReservationStatus(apiData);
    navPopLoading();

    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        data!.status = newStatus;
        rebuild();
      },
    );
  }
}
