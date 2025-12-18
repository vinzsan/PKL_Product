import 'package:get/get.dart';
import 'package:pkl_hummatech/core/services/project_service.dart';
import 'package:pkl_hummatech/data/models/projectitem/ProjectItem.dart';

class RecentProjectsController extends GetxController {
  final ProjectService service;

  RecentProjectsController(this.service);

  RxList<ProjectItem> projects = <ProjectItem>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadProjects();
  }

  Future<void> loadProjects() async {
    isLoading.value = true;

    projects.value = await service.fetchRecentProjects();

    isLoading.value = false;
  }
}