import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/spell_controller.dart';
import '../controllers/house_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(), permanent: true);
    Get.put(SpellController(), permanent: true);
    Get.put(HouseController(), permanent: true);
  }
}

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SpellController(), permanent: true);
    Get.put(HouseController(), permanent: true);
  }
}
