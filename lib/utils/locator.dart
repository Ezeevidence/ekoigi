import 'package:eko_igi/utils/shared_pref.dart';
import 'package:get_it/get_it.dart';

import '../repository/auth_repository.dart';


GetIt locator = GetIt.instance;

void setUpLocator() async{

  locator.registerLazySingleton(() => AuthService());
  await locator.allReady();


  // locator.registerLazySingleton(() => MaterialService());
  // locator.registerLazySingleton(() => LibraryService());
  // locator.registerLazySingleton(() => PublisherService());
  // locator.registerLazySingleton(() => SupportService());
  // locator.registerLazySingleton(() => NotificationService());
  // locator.registerLazySingleton(() => LeaderboardService());
  // locator.registerLazySingleton(() => LMSService());
  // locator.registerLazySingleton(() => ClassManagementService());
  //
  // locator.registerLazySingleton(() => PricingService());

}
