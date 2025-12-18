import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/presentation/global/presentasi/page/presentasi_page.dart';
import 'package:pkl_hummatech/presentation/mainapproved/project/controllers/project_controllers.dart';
import 'package:pkl_hummatech/presentation/mainapproved/project/views/route_project_views.dart';
import 'package:pkl_hummatech/presentation/mainapproved/project/widgets/tab_bar_widgets.dart';

class ProjekPage extends StatefulWidget {
  const ProjekPage({super.key});

  @override
  State<ProjekPage> createState() => _ProjekPageState();
}

class _ProjekPageState extends State<ProjekPage> {
  final ProjekController controller = Get.put(ProjekController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        title: Image.asset('assets/logo/logo.png', height: 70),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () => Get.toNamed(AppRoutes.NOTIFICATION),
          ),
        ],
      ),

      body: Column(
        children: [
          Obx(
            () => TabbarWidget(
              selectedIndex: controller.selectedTabIndex.value,
              onTabChange: controller.changeTab,
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.selectedTabIndex.value == 0) {
                return RouteProjekView();
              } else {
                return PresentasiPage();
              }
            }),
          ),
        ],
      ),
    );
  }
}