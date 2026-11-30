import 'package:get/get.dart';

import '../modules/art_of_birth/bindings/art_of_birth_binding.dart';
import '../modules/art_of_birth/views/art_of_birth_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.ART_OF_BIRTH,
      page: () => const ArtOfBirthView(),
      binding: ArtOfBirthBinding(),
    ),
  ];
}
