import 'package:get/get.dart';
import '../controllers/art_of_birth_controller.dart';

class ArtOfBirthBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<ArtOfBirthController>()) {
      Get.put<ArtOfBirthController>(
        ArtOfBirthController(),
        permanent: true,
      );
    }
  }
}
