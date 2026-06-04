import 'package:get/get.dart';

import '../modules/spendSummary/bindings/spend_summary_binding.dart';
import '../modules/spendSummary/views/spend_summary_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static final routes = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const SpendSummaryView(),
      binding: SpendSummaryBinding(),
    ),
  ];
}
