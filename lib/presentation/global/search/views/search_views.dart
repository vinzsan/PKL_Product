import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/search/widgets/noresult_section_widgets.dart';
import 'package:pkl_hummatech/presentation/global/search/widgets/recent_search_section_widgets.dart';
import 'package:pkl_hummatech/presentation/global/search/widgets/search_appbar_widgets.dart';
import 'package:pkl_hummatech/presentation/global/search/widgets/search_result_widgets.dart';
import 'package:pkl_hummatech/presentation/global/search/widgets/search_textfield_widgets.dart';
import '../controllers/search_controller.dart';

class SearchView extends GetView<SearchPageController> {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const SearchAppBar(),
      body: Column(
        children: [
          // Search TextField
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SearchTextField(
              controller: controller.searchTextController,
              onSubmitted: controller.onSearchSubmit,
            ),
          ),
          
          // Content Area
          Expanded(
            child: Obx(() {
              // Jika sedang mengetik dan belum ada hasil
              if (controller.searchQuery.isEmpty) {
                return const RecentSearchesSection();
              }
              
              // Jika tidak ada hasil
              if (!controller.hasResults.value && controller.searchResults.isEmpty) {
                return const NoResultsSection();
              }
              
              // Jika ada hasil pencarian
              return const SearchResultsSection();
            }),
          ),
        ],
      ),
    );
  }
}