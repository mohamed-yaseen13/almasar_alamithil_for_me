import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/order_details_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/pages/order_details_page.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_status_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrderDetailsProvider extends ChangeNotifier {
  OrderDetailsEntity order = OrderDetailsEntity(
    carImage: AppImages.orderCar5,
    carName: 'مرسيدس S-Class 2024',
    carSpecs: ['أوتوماتيك', 'بنزين', '5 مقاعد'],
    deliveryMethod: 'توصيل للعنوان',
    rentPeriod: '12 مارس - 15 مارس (3 أيام)',
    deliveryTime: 'AM 4 : 10',
    address: 'حي النخيل، الرياض، المملكة العربية السعودية',
    paymentMethod: 'Apple Pay',
    isCouponApplied: true,
    couponCode: 'RAMADAN 24',
    payment: Constants.globalContext().read<PaymentProvider>().payment,
  );
  void goTo() {
    Constants.globalContext().read<OrderStatusProvider>().activeStep =
        1; // to be deleted
    navP(OrderDetailsPage(order: order));
  }
}
