import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_type_provider.dart';
import 'package:almasar_alamithil/features/banners/presentation/providers/banners_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/cars_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/home_car_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_provider.dart';
import 'package:almasar_alamithil/features/favorite/presentation/providers/favorite_provider.dart';
import 'package:almasar_alamithil/features/home/presentation/providers/home_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_selector_provider.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
import 'package:almasar_alamithil/features/notifications/presentation/provider/notification_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/all_orders_filter_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/orders_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_status_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_summary/order_summary_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/rent_period_provider.dart';
import 'package:almasar_alamithil/features/payment/presentation/providers/payment_method_provider.dart';
import 'package:almasar_alamithil/features/questions/presentation/providers/faq_categories_provider.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:almasar_alamithil/features/sections/presentation/providers/section_provider.dart';
import 'package:almasar_alamithil/features/settings/presentation/providers/settings_provider.dart';
import 'package:almasar_alamithil/features/rental_conditions/presentation/providers/rental_conditions_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_filter_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_selector_provider.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_provider.dart';
import 'package:almasar_alamithil/features/zone/presentation/providers/areas_provider.dart';
import 'package:almasar_alamithil/features/zone/presentation/providers/cities_provider.dart';
import 'package:almasar_alamithil/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/Theme/theme_provider.dart';
import 'core/models/progress_provider.dart';
import 'features/chat/presentation/provider/chats_provider.dart';
import 'features/chat/presentation/provider/message_provider.dart';
import 'features/language/presentation/provider/language_provider.dart';
import 'features/onboarding/presentation/providers/onboarding_provider.dart';
import 'features/request_permission/background_provider.dart';
import 'features/request_permission/tracking/map_track_provider.dart';
import 'features/splash/presentation/providers/splash_provider.dart';
import 'features/tickets/presentation/provider/add_ticket_provider.dart';
import 'features/tickets/presentation/provider/important_ticket_values_provider.dart';
import 'features/tickets/presentation/provider/ticket_message_provider.dart';
import 'features/tickets/presentation/provider/tickets_category_provider.dart';
import 'features/tickets/presentation/provider/tickets_provider.dart';

class AppProviders extends StatelessWidget {
  const AppProviders({super.key, required this.child, required this.language});
  final Widget child;
  final LanguageProvider language;
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => language),
        ChangeNotifierProvider(create: (_) => BackgroundProvider()),
        ChangeNotifierProvider(create: (_) => MapTrackProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => SplashProvider()),
        ChangeNotifierProvider(create: (_) => OnboardingProvider()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => OtpProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => ProfileProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => NavBarProvider()),
        ChangeNotifierProvider(create: (_) => HomeCarProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => StationProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => StationSelectorProvider()),
        ChangeNotifierProvider(create: (_) => StationFilterProvider()),
        ChangeNotifierProvider(create: (_) => CreateOrderProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => DeliveryProvider()),
        ChangeNotifierProvider(create: (_) => RentPeriodProvider()),
        ChangeNotifierProvider(create: (_) => CouponProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => OrderDetailsProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => OrderSummaryProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => PaymentMethodProvider()),
        ChangeNotifierProvider(create: (_) => AddressProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => AddressSelectorProvider()),
        ChangeNotifierProvider(create: (_) => AllOrdersFilterProvider()),
        ChangeNotifierProvider(create: (_) => OrdersProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => OrderStatusProvider()),
        ChangeNotifierProvider(create: (_) => ReviewProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => SettingsProvider(sl.get())),
        ChangeNotifierProvider(
          create: (_) => RentalConditionsProvider(sl.get()),
        ),
        ChangeNotifierProvider(create: (_) => BranchProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => WalletProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => AddressTypeProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => BranchSelectorProvider()),
        ChangeNotifierProvider(create: (_) => BannersProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => SectionProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => CarsProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => CarDetailsProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => FaqCategoriesProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => FavoriteProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => CitiesProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => AreasProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => DriverProfileProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => NotificationProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => AddTicketProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => ImportantTicketValuesProvider()),
        ChangeNotifierProvider(create: (_) => TicketMessageProvider(sl.get())),
        ChangeNotifierProvider(
          create: (_) => TicketsCategoryProvider(sl.get()),
        ),
        ChangeNotifierProvider(create: (_) => TicketsProvider(sl.get())),
        ChangeNotifierProvider(create: (_) => LanguageSelectorProvider()),

        ChangeNotifierProvider(create: (_) => ChatsProvider(sl())),
        ChangeNotifierProvider(create: (_) => MessageProvider(sl())),
      ],
      child: child,
    );
  }
}
