import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/controllers/pernyataandiri_controllers.dart';

class PernyataanDiriBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PernyataanDiriController());
  }
}