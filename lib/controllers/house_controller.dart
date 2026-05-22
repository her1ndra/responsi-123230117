import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/house_model.dart';
import '../services/api_service.dart';

class HouseController extends GetxController {
  final ApiService _api = ApiService();
  final RxList<HouseModel> houses = <HouseModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxString selectedHouse = ''.obs;

  static const String _keySelectedHouse = 'selectedHouse';

  @override
  void onInit() {
    super.onInit();
    _loadSelectedHouse();
    fetchHouses();
  }

  Future<void> _loadSelectedHouse() async {
    final prefs = await SharedPreferences.getInstance();
    selectedHouse.value = prefs.getString(_keySelectedHouse) ?? '';
  }

  Future<void> fetchHouses() async {
    try {
      isLoading.value = true;
      error.value = '';
      houses.assignAll(await _api.getHouses());
    } catch (e) {
      error.value = 'Gagal memuat data: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> selectHouse(String houseName) async {
    final prefs = await SharedPreferences.getInstance();
    if (selectedHouse.value == houseName) {
      // Deselect
      await prefs.remove(_keySelectedHouse);
      selectedHouse.value = '';
    } else {
      await prefs.setString(_keySelectedHouse, houseName);
      selectedHouse.value = houseName;
    }
  }
}
