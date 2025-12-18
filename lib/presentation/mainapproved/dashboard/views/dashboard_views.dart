import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/controllers/dashboard_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/views/recent_project_view.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/widgets/project_chart_widget.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/widgets/project_section.dart';

import '../widgets/home_stat_card.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key, required this.controller});
  final DashboardController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GridView.count(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 9,
          mainAxisSpacing: 10,
          childAspectRatio: 1.8,
          children: [
            HomeStatCard(
              title: "Total Absensi",
              value: controller.totalAbsensi.value.toString(),
              icon: 'tas-kuning',
              iconColor: Colors.orange,
            ),
            HomeStatCard(
              title: "Total Masuk",
              value: controller.totalMasuk.value.toString(),
              icon: 'tas-ijo',
              iconColor: Colors.green,
            ),
            HomeStatCard(
              title: "Total Izin/Sakit",
              value: controller.totalIzin.value.toString(),
              icon: '2user',
              iconColor: Colors.purple,
            ),
            HomeStatCard(
              title: "Total Alpa",
              value: controller.totalAlpa.value.toString(),
              icon: 'red-flag',
              iconColor: Colors.red,
            ),
          ],
        ),

        const SizedBox(height: 25),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: const ProjectSection(),
        ),

        const SizedBox(height: 25),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ProjectChartWidget(),
        ),
        const SizedBox(height: 25),
        RecentProjectsView(),
      ],
    );
  }
}