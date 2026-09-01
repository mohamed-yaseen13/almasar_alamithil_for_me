import 'package:almasar_alamithil/core/helper_function/api.dart';
import 'package:almasar_alamithil/features/address/data/datasource/address_data_source.dart';
import 'package:almasar_alamithil/features/address/data/repositories/address_repo_imp.dart';
import 'package:almasar_alamithil/features/address/domain/repositories/address_repo.dart';
import 'package:almasar_alamithil/features/address/domain/usecases/address_use_cases.dart';
import 'package:almasar_alamithil/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:almasar_alamithil/features/auth/data/repositories/auth_repo_imp.dart';
import 'package:almasar_alamithil/features/auth/domain/repositories/auth_repo.dart';
import 'package:almasar_alamithil/features/auth/domain/usecases/auth_use_cases.dart';
import 'package:almasar_alamithil/features/banners/data/datasource/banner_data_source.dart';
import 'package:almasar_alamithil/features/banners/data/repositories/banner_repo_imp.dart';
import 'package:almasar_alamithil/features/banners/domain/repositories/banner_repo.dart';
import 'package:almasar_alamithil/features/banners/domain/usecases/banner_use_cases.dart';
import 'package:almasar_alamithil/features/branch/data/datasource/branch_data_source.dart';
import 'package:almasar_alamithil/features/branch/data/repositories/branch_repo_imp.dart';
import 'package:almasar_alamithil/features/branch/domain/repositories/branch_repo.dart';
import 'package:almasar_alamithil/features/branch/domain/usecases/branch_use_cases.dart';
import 'package:almasar_alamithil/features/car/data/datasource/car_data_source.dart';
import 'package:almasar_alamithil/features/car/data/repositories/car_repo_imp.dart';
import 'package:almasar_alamithil/features/car/domain/repositories/car_repo.dart';
import 'package:almasar_alamithil/features/car/domain/usecases/car_use_cases.dart';
import 'package:almasar_alamithil/features/coupon/data/datasource/coupon_data_source.dart';
import 'package:almasar_alamithil/features/coupon/data/repositories/coupon_repo_imp.dart';
import 'package:almasar_alamithil/features/coupon/domain/repositories/coupon_repo.dart';
import 'package:almasar_alamithil/features/coupon/domain/usecases/coupon_use_cases.dart';
import 'package:almasar_alamithil/features/driver/data/datasource/driver_data_source.dart';
import 'package:almasar_alamithil/features/driver/data/repositories/driver_repo_imp.dart';
import 'package:almasar_alamithil/features/driver/domain/repositories/driver_repo.dart';
import 'package:almasar_alamithil/features/driver/domain/usecases/driver_use_cases.dart';
import 'package:almasar_alamithil/features/favorite/data/datasource/favorite_data_source.dart';
import 'package:almasar_alamithil/features/favorite/data/repositories/favorite_repo_imp.dart';
import 'package:almasar_alamithil/features/favorite/domain/repositories/favorite_repo.dart';
import 'package:almasar_alamithil/features/favorite/domain/usecases/favorite_use_cases.dart';
import 'package:almasar_alamithil/features/notifications/data/data_sources/notification_data_source.dart';
import 'package:almasar_alamithil/features/notifications/data/repositories/notification_repo_impl.dart';
import 'package:almasar_alamithil/features/notifications/domain/repositories/notification_repo.dart';
import 'package:almasar_alamithil/features/notifications/domain/use_cases/notification_usecaese.dart';
import 'package:almasar_alamithil/features/order/data/datasource/order_data_source.dart';
import 'package:almasar_alamithil/features/order/data/repositories/order_repo_imp.dart';
import 'package:almasar_alamithil/features/order/domain/repositories/order_repo.dart';
import 'package:almasar_alamithil/features/order/domain/usecases/order_use_cases.dart';
import 'package:almasar_alamithil/features/questions/data/datasource/faq_category_data_source.dart';
import 'package:almasar_alamithil/features/questions/data/repositories/faq_category_repo_imp.dart';
import 'package:almasar_alamithil/features/questions/domain/repositories/faq_category_repo.dart';
import 'package:almasar_alamithil/features/questions/domain/usecases/faq_category_use_cases.dart';
import 'package:almasar_alamithil/features/sections/data/datasource/section_data_source.dart';
import 'package:almasar_alamithil/features/sections/data/repositories/section_repo_imp.dart';
import 'package:almasar_alamithil/features/sections/domain/repositories/section_repo.dart';
import 'package:almasar_alamithil/features/sections/domain/usecases/section_use_case.dart';
import 'package:almasar_alamithil/features/rental_conditions/data/datasource/rental_condition_data_source.dart';
import 'package:almasar_alamithil/features/rental_conditions/data/repositories/rental_condition_repo_imp.dart';
import 'package:almasar_alamithil/features/rental_conditions/domain/repositories/rental_condition_repo.dart';
import 'package:almasar_alamithil/features/rental_conditions/domain/usecases/rental_condition_use_cases.dart';
import 'package:almasar_alamithil/features/settings/data/datasource/settings_data_source.dart';
import 'package:almasar_alamithil/features/settings/data/repository/settings_repo_imp.dart';
import 'package:almasar_alamithil/features/settings/domain/repositories/settings_repo.dart';
import 'package:almasar_alamithil/features/settings/domain/usecases/settings_use_cases.dart';
import 'package:almasar_alamithil/features/station/data/datasource/station_data_source.dart';
import 'package:almasar_alamithil/features/station/data/repositories/station_repo_imp.dart';
import 'package:almasar_alamithil/features/station/domain/repositories/station_repo.dart';
import 'package:almasar_alamithil/features/station/domain/usecases/station_use_cases.dart';
import 'package:almasar_alamithil/features/wallet/data/datasource/wallet_data_source.dart';
import 'package:almasar_alamithil/features/wallet/data/repositories/wallet_repo_imp.dart';
import 'package:almasar_alamithil/features/wallet/domain/repositories/wallet_repo.dart';
import 'package:almasar_alamithil/features/wallet/domain/usecases/wallet_use_cases.dart';
import 'package:almasar_alamithil/features/zone/data/datasource/zone_data_source.dart';
import 'package:almasar_alamithil/features/zone/data/repositories/zone_repo_imp.dart';
import 'package:almasar_alamithil/features/zone/domain/repositories/zone_repo.dart';
import 'package:almasar_alamithil/features/zone/domain/usecases/zone_use_cases.dart';
import 'package:get_it/get_it.dart';

import 'features/chat/data/data_sources/remote.dart';
import 'features/chat/data/repositories/chat_repository_impl.dart';
import 'features/chat/domain/repositories/chat_repository.dart';
import 'features/chat/domain/use_cases/chat_usecases.dart';
import 'features/tickets/data/datasources/remote_tickets_data_source.dart';
import 'features/tickets/data/repositories/tickets_repo_impl.dart';
import 'features/tickets/domain/repositories/tickets_repository.dart';
import 'features/tickets/domain/usecases/tickets_use_case.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // API
  sl.registerSingleton<ApiHandel>(ApiHandel.getInstance);

  // Auth
  sl.registerSingleton<AuthRemoteDataSource>(AuthRemoteDataSource(sl.get()));
  sl.registerSingleton<AuthRepo>(AuthRepoImp(sl.get()));
  sl.registerSingleton<AuthUseCases>(AuthUseCases(sl.get()));

  // Banner
  sl.registerSingleton<BannerDataSource>(BannerDataSource());
  sl.registerSingleton<BannerRepo>(BannerRepoImp(sl.get()));
  sl.registerSingleton<BannerUseCases>(BannerUseCases(sl.get()));

  // Station
  sl.registerSingleton<StationDataSource>(StationDataSource());
  sl.registerSingleton<StationRepo>(StationRepoImp(sl.get()));
  sl.registerSingleton<StationUseCases>(StationUseCases(sl.get()));

  // Car
  sl.registerSingleton<CarDataSource>(CarDataSource());
  sl.registerSingleton<CarRepo>(CarRepoImp(sl.get()));
  sl.registerSingleton<CarUseCases>(CarUseCases(sl.get()));

  // Section
  sl.registerSingleton<SectionDataSource>(SectionDataSource());
  sl.registerSingleton<SectionRepo>(SectionRepoImp(sl.get()));
  sl.registerSingleton<SectionUseCases>(SectionUseCases(sl.get()));

  sl.registerSingleton<RentalConditionDataSource>(RentalConditionDataSource());
  sl.registerSingleton<RentalConditionRepo>(RentalConditionRepoImp(sl.get()));
  sl.registerSingleton<RentalConditionUseCases>(
    RentalConditionUseCases(sl.get()),
  );

  // FaqCategory
  sl.registerSingleton<FaqCategoryDataSource>(FaqCategoryDataSource());
  sl.registerSingleton<FaqCategoryRepo>(FaqCategoryRepoImp(sl.get()));
  sl.registerSingleton<FaqCategoryUseCases>(FaqCategoryUseCases(sl.get()));

  // Address
  sl.registerSingleton<AddressDataSource>(AddressDataSource());
  sl.registerSingleton<AddressRepo>(AddressRepoImp(sl.get()));
  sl.registerSingleton<AddressUseCases>(AddressUseCases(sl.get()));

  // Branch
  sl.registerSingleton<BranchDataSource>(BranchDataSource());
  sl.registerSingleton<BranchRepo>(BranchRepoImp(sl.get()));
  sl.registerSingleton<BranchUseCases>(BranchUseCases(sl.get()));

  // Order
  sl.registerSingleton<OrderDataSource>(OrderDataSource());
  sl.registerSingleton<OrderRepo>(OrderRepoImp(sl.get()));
  sl.registerSingleton<OrderUseCases>(OrderUseCases(sl.get()));

  // Coupon
  sl.registerSingleton<CouponDataSource>(CouponDataSource());
  sl.registerSingleton<CouponRepo>(CouponRepoImp(sl.get()));
  sl.registerSingleton<CouponUseCases>(CouponUseCases(sl.get()));

  // Favorite
  sl.registerSingleton<FavoriteDataSource>(FavoriteDataSource());
  sl.registerSingleton<FavoriteRepo>(FavoriteRepoImp(sl.get()));
  sl.registerSingleton<FavoriteUseCases>(FavoriteUseCases(sl.get()));

  // Wallet
  sl.registerSingleton<WalletDataSource>(WalletDataSource());
  sl.registerSingleton<WalletRepo>(WalletRepoImp(sl.get()));
  sl.registerSingleton<WalletUseCases>(WalletUseCases(sl.get()));

  // Settings
  sl.registerSingleton<SettingsDataSource>(SettingsDataSource());
  sl.registerSingleton<SettingsRepo>(SettingsRepoImp(sl.get()));
  sl.registerSingleton<SettingsUseCases>(SettingsUseCases(sl.get()));

  // Zone
  sl.registerSingleton<ZoneDataSource>(ZoneDataSource());
  sl.registerSingleton<ZoneRepo>(ZoneRepoImp(sl.get()));
  sl.registerSingleton<ZoneUseCases>(ZoneUseCases(sl.get()));

  // Driver
  sl.registerSingleton<DriverDataSource>(DriverDataSource());
  sl.registerSingleton<DriverRepo>(DriverRepoImp(sl.get()));
  sl.registerSingleton<DriverUseCases>(DriverUseCases(sl.get()));

  // Notifications
  sl.registerSingleton<NotificationDataSource>(NotificationDataSource());
  sl.registerSingleton<NotificationRepo>(NotificationRepoImpl(sl.get()));
  sl.registerSingleton<NotificationUseCases>(NotificationUseCases(sl.get()));

  // tickets
  sl.registerSingleton<RemoteTicketsDataSource>(
    RemoteTicketsDataSource(sl.get()),
  );
  sl.registerSingleton<TicketsRepository>(TicketsRepoImpl(sl.get()));
  sl.registerSingleton<TicketsUseCase>(TicketsUseCase(sl.get()));

  // Chat
  sl.registerSingleton<ChatRemoteDataSources>(ChatRemoteDataSources(sl.get()));
  sl.registerSingleton<ChatRepository>(ChatRepositoryImpl(sl.get()));
  sl.registerSingleton<ChatUseCases>(ChatUseCases(sl.get()));
}
