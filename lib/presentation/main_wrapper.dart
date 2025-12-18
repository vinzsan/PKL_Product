import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/mainapproved/project/controllers/project_controllers.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/applied_jobs/controllers/applied_jobs_controller.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/controllers/lowongan_controllers.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/pages/lowongan_page.dart';
import 'package:pkl_hummatech/presentation/global/profile/controllers/profile_controller.dart';
import 'package:pkl_hummatech/presentation/main_controller.dart';

// Controllers
import 'package:pkl_hummatech/presentation/mainapproved/absensi/controllers/absensi_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/controllers/dashboard_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/controllers/dashboard_chart_controller.dart';
import 'package:pkl_hummatech/core/services/project_service.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/controllers/recent_projects_controller.dart';

// User UNAPPROVED Pages
import 'package:pkl_hummatech/presentation/mainunapproved/home/pages/home_lowongan_page.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/applied_jobs/pages/applied_jobs_page.dart';
import 'package:pkl_hummatech/presentation/global/profile/pages/profile_page.dart';

// User APPROVED Pages
import 'package:pkl_hummatech/presentation/mainapproved/project/pages/project_pages.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/pages/absensi_page.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/pages/dashboard_page.dart';
import 'package:pkl_hummatech/presentation/mainapproved/piket/pages/piket_page.dart';

// Bottom Navbars
import 'package:pkl_hummatech/shared/widgets/navigation/UnapprovedBottomNav.dart';
import 'package:pkl_hummatech/shared/widgets/navigation/ApprovedBottomNav.dart';

class MainWrapper extends StatelessWidget {
  const MainWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MainWrapperController());
    
    return Obx(() {
      return controller.isApproved
          ? const MainWrapperApproved()
          : const MainWrapperUnapproved();
    });
  }
}

// ============================================================================
// USER BELUM APPROVED - 4 Tabs
// ============================================================================
class MainWrapperUnapproved extends StatelessWidget {
  const MainWrapperUnapproved({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MainWrapperController());

    Get.put(AppliedJobsController(), permanent: true);
    Get.put(LowonganControllers(), permanent: true);  
    Get.put(ProfileController(), permanent: true);

    final List<Widget> pages = [
      const HomeLowonganPage(),
      AppliedJobsPage(),
      const LowonganPage(),
      ProfilePage(),
    ];

    return Obx(() => Scaffold(
          body: IndexedStack(
            index: controller.currentIndex.value,
            children: pages,
          ),
          bottomNavigationBar: const UnapprovedBottomNav(),
        ));
  }
}

// ============================================================================
// USER SUDAH APPROVED - 5 Tabs
// ============================================================================
class MainWrapperApproved extends StatefulWidget {
  const MainWrapperApproved({Key? key}) : super(key: key);

  @override
  State<MainWrapperApproved> createState() => _MainWrapperApprovedState();
}

class _MainWrapperApprovedState extends State<MainWrapperApproved> {
  @override
  void initState() {
    super.initState();
    // ✅ INJECT SEMUA CONTROLLERS DI initState
    _initializeControllers();
  }

  void _initializeControllers() {
    // Project Controller
    if (!Get.isRegistered<ProjekController>()) {
      Get.put(ProjekController(), permanent: true);
      print('✅ ProjekController injected');
    }

    // ✅ Absensi Controller - PENTING!
    if (!Get.isRegistered<AbsensiController>()) {
      Get.put(AbsensiController(), permanent: true);
      print('✅ AbsensiController injected');
    }

    // ✅ Dashboard Controllers - PENTING!
    if (!Get.isRegistered<DashboardController>()) {
      Get.put(DashboardController(), permanent: true);
      print('✅ DashboardController injected');
    }
    
    if (!Get.isRegistered<DashboardChartController>()) {
      Get.put(DashboardChartController(), permanent: true);
      print('✅ DashboardChartController injected');
    }

    // Project Service & Recent Projects
    if (!Get.isRegistered<ProjectService>()) {
      Get.put(ProjectService(), permanent: true);
      print('✅ ProjectService injected');
    }
    
    if (!Get.isRegistered<RecentProjectsController>()) {
      Get.put(
        RecentProjectsController(Get.find<ProjectService>()), 
        permanent: true
      );
      print('✅ RecentProjectsController injected');
    }

    // Profile Controller
    if (!Get.isRegistered<ProfileController>()) {
      Get.put(ProfileController(), permanent: true);
      print('✅ ProfileController injected');
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainWrapperController>();

    final List<Widget> pages = [
      const ProjekPage(),
      const AbsensiPage(),
      const DashboardPage(),
      const PiketPage(),
      ProfilePage(),
    ];

    return Obx(() => Scaffold(
          body: IndexedStack(
            index: controller.currentIndex.value,
            children: pages,
          ),
          bottomNavigationBar: const ApprovedBottomNav(),
        ));
  }
}