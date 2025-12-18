import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ✅ UBAH NAMA CLASS untuk menghindari konflik dengan Flutter Material SearchController
class SearchPageController extends GetxController {
  final TextEditingController searchTextController = TextEditingController();
  
  final RxString searchQuery = ''.obs;
  final RxList<JobItem> searchResults = <JobItem>[].obs;
  final RxList<String> recentSearches = <String>[
    'Hummatech Malang',
    'Hummatech Banyuwangi',
    'PT Inka Kerasa',
    'SMK 6 Muhammadiyah',
    'Office Pagani',
    'PT Hummatech Malang Karangploso',
  ].obs;
  
  final RxBool isSearching = false.obs;
  final RxBool hasResults = true.obs;

  @override
  void onInit() {
    super.onInit();
    searchTextController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    searchTextController.dispose();
    super.onClose();
  }

  void _onSearchChanged() {
    searchQuery.value = searchTextController.text;
    if (searchQuery.value.isNotEmpty) {
      performSearch();
    } else {
      searchResults.clear();
      hasResults.value = true;
    }
  }

  void performSearch() {
    isSearching.value = true;
    
    // Simulasi pencarian
    Future.delayed(const Duration(milliseconds: 300), () {
      if (searchQuery.value.toLowerCase().contains('hummatech')) {
        // Jika query mengandung "hummatech", tampilkan hasil
        searchResults.value = [
          JobItem(
            title: 'Senior Backend Engineer',
            company: 'Hummatech',
            location: 'Malang, Karangploso',
            isNew: true,
          ),
          JobItem(
            title: 'Senior Backend Engineer',
            company: 'Hummatech',
            location: 'Malang, Karangploso',
            isNew: true,
          ),
          JobItem(
            title: 'Senior Backend Engineer',
            company: 'Hummatech',
            location: 'Malang, Karangploso',
            isNew: true,
          ),
          JobItem(
            title: 'Senior Backend Engineer',
            company: 'Hummatech',
            location: 'Malang, Karangploso',
            isNew: true,
          ),
        ];
        hasResults.value = true;
      } else {
        // Jika tidak ada hasil
        searchResults.clear();
        hasResults.value = false;
      }
      isSearching.value = false;
    });
  }

  void onSearchSubmit(String query) {
    if (query.isNotEmpty && !recentSearches.contains(query)) {
      recentSearches.insert(0, query);
      if (recentSearches.length > 10) {
        recentSearches.removeLast();
      }
    }
  }

  void removeRecentSearch(String search) {
    recentSearches.remove(search);
  }

  void clearAllRecentSearches() {
    recentSearches.clear();
  }

  void onRecentSearchTap(String search) {
    searchTextController.text = search;
    searchQuery.value = search;
    performSearch();
  }

  void clearSearch() {
    searchTextController.clear();
    searchQuery.value = '';
    searchResults.clear();
    hasResults.value = true;
  }
}

class JobItem {
  final String title;
  final String company;
  final String location;
  final bool isNew;

  JobItem({
    required this.title,
    required this.company,
    required this.location,
    this.isNew = false,
  });
}