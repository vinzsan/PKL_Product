import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/search/controllers/search_controller.dart';
import 'package:pkl_hummatech/presentation/global/search/widgets/job_card_widgets.dart';

class SearchResultsSection extends GetView<SearchPageController> {
  const SearchResultsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Obx(() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Latest jobs',
              style: TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.w700, // ✅ BOLD SEPERTI FIGMA
                color: Colors.black,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.searchResults.length,
              itemBuilder: (context, index) {
                final job = controller.searchResults[index];
                return JobCard(job: job);
              },
            ),
          ),
        ],
      )),
    );
  }
}