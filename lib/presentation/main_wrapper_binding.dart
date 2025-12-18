import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/main_controller.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/applied_jobs/controllers/applied_jobs_controller.dart';
import 'package:pkl_hummatech/presentation/global/profile/controllers/profile_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/project/controllers/project_controllers.dart';

class MainWrapperBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainWrapperController>(() => MainWrapperController());
  }
}

class UnapprovedMainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppliedJobsController>(() => AppliedJobsController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}

class ApprovedMainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProjekController>(() => ProjekController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}