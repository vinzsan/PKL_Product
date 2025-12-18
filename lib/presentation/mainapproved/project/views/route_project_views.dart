import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/mainapproved/project/controllers/project_controllers.dart';
import 'package:pkl_hummatech/presentation/mainapproved/project/widgets/project_card.dart';

class RouteProjekView extends StatelessWidget {
  RouteProjekView({super.key});

  final ProjekController controller = Get.find<ProjekController>();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.projekList.length,
      itemBuilder: (context, index) {
        final item = controller.projekList[index];

        return ProjekCard(
          title: item["title"],
          progress: item["progress"],
          subtitle: item["status"],
        );
      },
    );
  }
}