import 'package:get/get.dart';
import '../views/login_view.dart';
import '../views/home_view.dart';
import '../views/spell_view.dart';
import '../views/favorite_spell_view.dart';
import '../views/house_view.dart';
import '../views/profile_view.dart';
import '../bindings/app_binding.dart';

abstract class AppRoutes {
  static const login = '/login';
  static const home = '/home';
  static const spells = '/spells';
  static const favoriteSpells = '/favorite-spells';
  static const houses = '/houses';
  static const profile = '/profile';
}

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.login, page: () => const LoginView()),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(name: AppRoutes.spells, page: () => const SpellView()),
    GetPage(name: AppRoutes.favoriteSpells, page: () => const FavoriteSpellView()),
    GetPage(name: AppRoutes.houses, page: () => const HouseView()),
    GetPage(name: AppRoutes.profile, page: () => const ProfileView()),
  ];
}
