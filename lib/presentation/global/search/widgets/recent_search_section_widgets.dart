import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/search/controllers/search_controller.dart';

class RecentSearchesSection extends GetView<SearchPageController> {
  const RecentSearchesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // Background putih utama
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8), // Padding umum
      child: Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bagian header "Recent Searches" dengan tombol Clear all
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Recent Searches',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  TextButton(
                    onPressed: controller.clearAllRecentSearches,
                    child: const Text(
                      'Clear all',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF0D5EF4),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Daftar recent searches
              Expanded(
                child: ListView.builder(
                  itemCount: controller.recentSearches.length,
                  itemBuilder: (context, index) {
                    final search = controller.recentSearches[index];
                    return Column(
                      children: [
                        // Bungkus Row dengan GestureDetector untuk tap pada teks
                        GestureDetector(
                          onTap: () => controller.onRecentSearchTap(search),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    search,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                // Ikon silang dengan GestureDetector terpisah untuk hapus
                                GestureDetector(
                                  onTap: () => controller.removeRecentSearch(search),
                                  child: Container(
                                    width: 20,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: const Color.fromARGB(255, 108, 107, 107),
                                        width: 2,
                                      ),
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.close,
                                        size: 16,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Garis bawah sebagai border bottom, dengan margin supaya tidak full lebar
                        Container(
                          height: 1,
                          margin: const EdgeInsets.only(left: 5, right: 10),
                          color: const Color.fromARGB(255, 197, 197, 197),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          )),
    );
  }
}