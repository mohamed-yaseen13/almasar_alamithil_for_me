import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_type_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_filter_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/home/presentation/providers/home_provider.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/all_orders_filter_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/all_orders_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_status_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_summary/order_summary_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/rent_period_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/providers/question_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_filter_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_selector_provider.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_provider.dart';
import 'package:almasar_alamithil/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/Theme/theme_provider.dart';
import 'core/models/progress_provider.dart';
import 'features/language/presentation/provider/language_provider.dart';
import 'features/onboarding/presentation/providers/onboarding_provider.dart';
import 'features/splash_screen/presentation/providers/splash_provider.dart';

class AppProviders extends StatelessWidget {
  const AppProviders({super.key, required this.child, required this.language});
  final Widget child;
  final LanguageProvider language;
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => language),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => SplashProvider()),
        ChangeNotifierProvider(create: (_) => OnboardingProvider()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => OtpProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => ProfileProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => NavBarProvider()),
        ChangeNotifierProvider(create: (_) => CarProvider()),
        ChangeNotifierProvider(create: (_) => StationProvider()),
        ChangeNotifierProvider(create: (_) => StationSelectorProvider()),
        ChangeNotifierProvider(create: (_) => StationFilterProvider()),
        ChangeNotifierProvider(create: (_) => CreateOrderProvider()),
        ChangeNotifierProvider(create: (_) => DeliveryProvider()),
        ChangeNotifierProvider(create: (_) => RentPeriodProvider()),
        ChangeNotifierProvider(create: (_) => CouponProvider()),
        ChangeNotifierProvider(create: (_) => PaymentProvider()),
        ChangeNotifierProvider(create: (_) => OrderDetailsProvider()),
        ChangeNotifierProvider(create: (_) => OrderSummaryProvider()),
        ChangeNotifierProvider(create: (_) => PaymentMethodProvider()),
        ChangeNotifierProvider(create: (_) => AddressProvider()),
        ChangeNotifierProvider(create: (_) => AddressSelectorProvider()),
        ChangeNotifierProvider(create: (_) => AllOrdersFilterProvider()),
        ChangeNotifierProvider(create: (_) => AllOrdersProvider()),
        ChangeNotifierProvider(create: (_) => OrderStatusProvider()),
        ChangeNotifierProvider(create: (_) => ReviewProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => BranchProvider()),
        ChangeNotifierProvider(create: (_) => BranchFilterProvider()),
        ChangeNotifierProvider(create: (_) => WalletProvider()),
        ChangeNotifierProvider(create: (_) => AddressTypeProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => BranchSelectorProvider()),
        ChangeNotifierProvider(create: (_) => QuestionProvider()),
      ],
      child: child,
    );
  }
}
