import 'package:get/get.dart';
import 'package:pkl_hummatech/core/services/project_service.dart';
import '../controllers/dashboard_chart_controller.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/recent_projects_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProjectService>(() => ProjectService());
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<DashboardChartController>(() => DashboardChartController());
    // ✅ HAPUS NavigationController - tidak diperlukan lagi
    Get.lazyPut<RecentProjectsController>(() => RecentProjectsController(Get.find<ProjectService>()));
  }
}