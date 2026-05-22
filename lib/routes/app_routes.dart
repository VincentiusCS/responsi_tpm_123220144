import 'package:get/get.dart';
import '../views/login_page.dart';
import '../views/home_page.dart';
import '../views/spell_view.dart';
import '../views/favorite_spell_page.dart';
import '../views/house_view.dart';
import '../views/profile_page.dart';

class AppRoutes {
  static const login = '/login';
  static const home = '/home';
  static const spells = '/spells';
  static const favorites = '/favorites';
  static const houses = '/houses';
  static const profile = '/profile';

  static final routes = [
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: home, page: () => const HomePage()),
    GetPage(name: spells, page: () => const SpellView()),
    GetPage(name: favorites, page: () => const FavoriteSpellPage()),
    GetPage(name: houses, page: () => const HouseView()),
    GetPage(name: profile, page: () => const ProfilePage()),
  ];
}
