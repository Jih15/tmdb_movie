import 'package:get/get.dart';

import '../controllers/release_controller.dart';

class ReleaseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReleaseController>(
      () => ReleaseController(),
    );
  }
}
