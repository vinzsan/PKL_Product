import 'package:get/get.dart';
import 'package:flutter/material.dart';

class FilterController extends GetxController {
  // Tab 0 = Magang, Tab 1 = Perusahaan
  final selectedTab = 0.obs;

  // Search
  final searchController = TextEditingController();
  final searchQuery = ''.obs;

  // SINGLE FILTER
  final selectedFilter = 'Select Filter'.obs;

  // FILTER OPTIONS BASED ON TAB
  List<String> get filterOptions {
    if (selectedTab.value == 0) {
      // Magang: Job categories
      return [
        'Select Filter',
        'UI/UX Design',
        'Mobile Developer',
        'Backend Developer',
        'Frontend Developer',
        'Digital Marketing',
        'Product Management',
      ];
    } else {
      // Perusahaan: Company names
      return [
        'Select Filter',
        'PT HummaTech Malang',
        'PT HummaTech Cabang Banyuwangi',
      ];
    }
  }

  // ================================
  // DATA DUMMY
  // ================================
  final List<Map<String, String>> _magangData = [
    {'title': 'Magang Divisi UI/UX', 'applicants': '61 Pelamar'},
    {'title': 'Magang Divisi Digital Marketing', 'applicants': '62 Pelamar'},
    {'title': 'Magang Divisi Mobile Developer', 'applicants': '63 Pelamar'},
    {'title': 'Magang Divisi Frontend Developer', 'applicants': '64 Pelamar'},
    {'title': 'Magang Divisi Backend Developer', 'applicants': '65 Pelamar'},
    {'title': 'Magang Divisi Product Management', 'applicants': '66 Pelamar'},
  ];

  final List<Map<String, String>> _perusahaanData = [
    {'title': 'PT HummaTech Malang', 'applicants': '67 Pelamar'},
    {'title': 'PT HummaTech Cabang Banyuwangi', 'applicants': '45 Pelamar'},
  ];

  // ================================
  // GET DATA SESUAI TAB
  // ================================
  List<Map<String, String>> get currentData =>
      selectedTab.value == 0 ? _magangData : _perusahaanData;

  // ================================
  // FILTER FINAL (FILTER + SEARCH)
  // ================================
  List<Map<String, String>> get filteredData {
    List<Map<String, String>> list = currentData;

    // FILTER kategori
    if (selectedFilter.value != 'Select Filter') {
      list = list.where((item) {
        return item['title']!.toLowerCase().contains(
          selectedFilter.value.toLowerCase(),
        );
      }).toList();
    }

    // SEARCH
    if (searchQuery.value.isNotEmpty) {
      list = list.where((item) {
        return item['title']!.toLowerCase().contains(
          searchQuery.value.toLowerCase(),
        );
      }).toList();
    }

    return list;
  }

  // ================================
  // TEXT SEARCH
  // ================================
  String get searchHintText =>
      selectedTab.value == 0 ? 'Search for magang' : 'Search for companies';

  // ================================
  // CHANGE TAB
  // ================================
  void changeTab(int index) {
    selectedTab.value = index;

    // Reset search ketika ganti tab
    searchQuery.value = '';
    searchController.clear();

    // Reset filter juga
    selectedFilter.value = 'Select Filter';
  }

  // ================================
  // UPDATE SEARCH
  // ================================
  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  // ================================
  // UPDATE FILTER
  // ================================
  void updateFilter(String value) {
    selectedFilter.value = value;
  }

  // ================================
  // CLOSE FILTER POPUP
  // ================================
  void closeFilter() {
    Get.back();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
