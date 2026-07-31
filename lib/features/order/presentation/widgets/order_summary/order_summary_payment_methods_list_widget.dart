// import 'package:almasar_alamithil/core/constants/app_images.dart';
// import 'package:almasar_alamithil/core/theme/app_theme.dart';
// import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
// import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
// import 'package:almasar_alamithil/features/payment/domain/entities/payment_method_entity.dart';
// import 'package:almasar_alamithil/features/order/presentation/widgets/order_summary/order_summary_payment_method_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class OrderSummaryPaymentMethodsListWidget extends StatelessWidget {
//   final OrderEntity order;
//
//   const OrderSummaryPaymentMethodsListWidget({super.key, required this.order});
//
//   @override
//   Widget build(BuildContext context) {
//     List<PaymentMethodEntity> list = [
//       PaymentMethodEntity(id: 0, icon: AppImages.creditPayIcon, name: 'wallet'),
//       PaymentMethodEntity(
//         id: 1,
//         icon: AppImages.applePayIcon2,
//         name: 'apple_pay',
//       ),
//       PaymentMethodEntity(id: 2, icon: AppImages.cashIcon, name: 'cash'),
//     ];
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           LanguageProvider.translate('order', 'payment_method'),
//           style: context.text.titleMedium,
//         ),
//         SizedBox(height: 12.h),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: List.generate(list.length, (index) {
//             return OrderSummaryPaymentMethodWidget(
//               entity: list[index],
//               isSelected: order.paymentMethod == list[index].name,
//             );
//           }),
//         ),
//       ],
//     );
//   }
// }
