import 'package:get/get.dart';
import '../controllers/filter_controllers.dart';

class FilterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FilterController>(() => FilterController());
  }
}