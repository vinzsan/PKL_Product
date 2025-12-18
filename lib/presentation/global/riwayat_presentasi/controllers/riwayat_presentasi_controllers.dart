import 'package:flutter/material.dart';
import 'package:pkl_hummatech/data/models/riwayat_presentasi/riwayat_presentasi_models.dart';

class RiwayatPresentasiController extends ChangeNotifier {
  // Filter options
  final List<String> statusOptions = ['All', 'Dijadwalkan', 'Selesai'];
  final List<String> metodeOptions = ['All', 'Online', 'Offline'];

  String statusFilter = 'All';
  String metodeFilter = 'All';
  String searchQuery = '';

  // Pagination
  int currentPage = 1;
  int itemsPerPage = 10;

  // Dummy data
  final List<RiwayatPresentasiModel> _allData = List.generate(
    50,
    (i) => RiwayatPresentasiModel(
      project: 'Pengenalan ${(i % 3) + 1}',
      date: 'Rabu, 06 Agustus 2025',
      time: '12.00 - 14.00',
      method: i % 2 == 0 ? 'Offline' : 'Online',
      location: 'PT. Hummatech',
      status: i % 3 == 0 ? 'Dijadwalkan' : 'Selesai',
    ),
  );

  // Filtered data
  List<RiwayatPresentasiModel> get filteredData {
    return _allData.where((item) {
      bool matchStatus = statusFilter == 'All' || item.status == statusFilter;
      bool matchMetode = metodeFilter == 'All' || item.method == metodeFilter;
      bool matchSearch = searchQuery.isEmpty ||
          item.project.toLowerCase().contains(searchQuery.toLowerCase()) ||
          item.location.toLowerCase().contains(searchQuery.toLowerCase());

      return matchStatus && matchMetode && matchSearch;
    }).toList();
  }

  // Paginated data
  List<RiwayatPresentasiModel> get paginatedData {
    final startIndex = (currentPage - 1) * itemsPerPage;
    final endIndex = startIndex + itemsPerPage;
    
    if (startIndex >= filteredData.length) return [];
    
    return filteredData.sublist(
      startIndex,
      endIndex > filteredData.length ? filteredData.length : endIndex,
    );
  }

  int get totalPages {
    return (filteredData.length / itemsPerPage).ceil();
  }

  // Methods
  void changeStatusFilter(String value) {
    statusFilter = value;
    currentPage = 1;
    notifyListeners();
  }

  void changeMetodeFilter(String value) {
    metodeFilter = value;
    currentPage = 1;
    notifyListeners();
  }

  void updateSearch(String value) {
    searchQuery = value;
    currentPage = 1;
    notifyListeners();
  }

  void changePage(int page) {
    if (page >= 1 && page <= totalPages) {
      currentPage = page;
      notifyListeners();
    }
  }
}