import 'package:get/get.dart';

import '../views/login_view.dart';
import '../views/character_view.dart';
import '../views/character_detail_view.dart';
import '../views/spells_view.dart';
import '../views/favorite_spells_view.dart';

class AppRoutes {

  static final routes = [

    GetPage(
      name: '/login',
      page: () => LoginView(),
    ),

    GetPage(
      name: '/characters',
      page: () => CharacterView(),
    ),

    GetPage(
      name: '/character-detail',
      page: () => CharacterDetailView(),
    ),

    GetPage(
      name: '/spells',
      page: () => SpellsView(),
    ),

    GetPage(
      name: '/favorite-spells',
      page: () => FavoriteSpellsView(),
    ),
  ];
}