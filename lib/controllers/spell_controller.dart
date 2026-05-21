import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../models/spell_model.dart';
import '../services/api_service.dart';
import '../services/notification_service.dart';

class SpellController extends GetxController {

  var spells = <SpellModel>[].obs;

  var favorites = <dynamic>[].obs;

  var isLoading = true.obs;

  late Box box;

  @override
  void onInit() {

    super.onInit();

    box = Hive.box('favorite_spells');

    fetchSpells();

    loadFavorites();
  }

  /// GET SPELL DATA
  void fetchSpells() async {

    try {

      isLoading(true);

      var result =
          await ApiService.getSpells();

      spells.assignAll(result);

    } finally {

      isLoading(false);
    }
  }

  /// LOAD FAVORITE
  void loadFavorites() {

    favorites.assignAll(
      box.values.toList(),
    );
  }

  /// CHECK FAVORITE
  bool isFavorite(String spell) {

    return box.containsKey(spell);
  }

  /// TOGGLE FAVORITE
  void toggleFavorite(
    SpellModel spell,
  ) async {

    if (isFavorite(spell.spell)) {

      await box.delete(
        spell.spell,
      );

    } else {

      await box.put(

        spell.spell,

        spell.toJson(),
      );
    }

    loadFavorites();
  }

  /// REMOVE FAVORITE
  void removeFavorite(
    String spell,
  ) async {

    await box.delete(spell);

    loadFavorites();

    await NotificationService
        .showNotification(

      'Favorite Dihapus',

      '$spell berhasil dihapus',
    );
  }
}