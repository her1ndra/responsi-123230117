import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/spell_model.dart';
import '../services/api_service.dart';

class SpellController extends GetxController {
  final ApiService _api = ApiService();
  final RxList<SpellModel> spells = <SpellModel>[].obs;
  final RxList<SpellModel> favorites = <SpellModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  late Box<SpellModel> _box;

  @override
  void onInit() {
    super.onInit();
    _box = Hive.box<SpellModel>('favoriteSpells');
    _loadFavorites();
    fetchSpells();
  }

  void _loadFavorites() {
    favorites.assignAll(_box.values.toList());
  }

  Future<void> fetchSpells() async {
    try {
      isLoading.value = true;
      error.value = '';
      spells.assignAll(await _api.getSpells());
    } catch (e) {
      error.value = 'Gagal memuat data: $e';
    } finally {
      isLoading.value = false;
    }
  }

  bool isFavorite(SpellModel spell) =>
      _box.values.any((s) => s.index == spell.index);

  Future<void> toggleFavorite(SpellModel spell) async {
    if (isFavorite(spell)) {
      final key = _box.keys.firstWhere(
        (k) => _box.get(k)?.index == spell.index,
        orElse: () => null,
      );
      if (key != null) await _box.delete(key);
      _loadFavorites();
      Get.snackbar(
        'Removed',
        '${spell.spell} removed from the list!',
        backgroundColor: const Color(0xFFD32F2F),
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(8),
        borderRadius: 4,
        duration: const Duration(milliseconds: 2500),
        animationDuration: const Duration(milliseconds: 150),
        isDismissible: true,
        forwardAnimationCurve: Curves.easeOutCubic,
        reverseAnimationCurve: Curves.easeInCubic,
      );
    } else {
      await _box.add(spell);
      _loadFavorites();
      Get.snackbar(
        'Add!',
        '${spell.spell} successfully added to the list!',
        backgroundColor: const Color(0xFF2E7D32),
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(8),
        borderRadius: 4,
        duration: const Duration(milliseconds: 2500),
        animationDuration: const Duration(milliseconds: 150),
        isDismissible: true,
        forwardAnimationCurve: Curves.easeOutCubic,
        reverseAnimationCurve: Curves.easeInCubic,
      );
    }
  }

  Future<void> removeFavorite(SpellModel spell) async {
    final key = _box.keys.firstWhere(
      (k) => _box.get(k)?.index == spell.index,
      orElse: () => null,
    );
    if (key != null) await _box.delete(key);
    _loadFavorites();
  }
}
