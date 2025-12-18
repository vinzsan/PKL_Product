import 'package:flutter/widgets.dart';

/// Controller used by Picket pages. Provides both morning/evening datasets
/// and a schedule-style API (filteredSchedules) used by some views.
class PiketController {
  final TextEditingController searchController = TextEditingController();
  String selectedShift = 'Morning';

  final List<Map<String, dynamic>> morningData = [
    {'day': 'Monday', 'people': 'Reivan, Bagas, Onky, Nafhsiya'},
    {'day': 'Tuesday', 'people': 'Reivan, Bagas, Onky, Nafhsiya'},
    {'day': 'Wednesday', 'people': 'Sofi, Rangga, Reivan, Bagas'},
    {'day': 'Thursday', 'people': 'Reivan, Bagas, Onky, Nafhsiya'},
    {'day': 'Friday', 'people': 'Reivan, Bagas, Onky, Nafhsiya'},
  ];

  final List<Map<String, dynamic>> eveningData = [
    {'day': 'Monday', 'people': 'Tim B, Cahyo, Dita, Lina, Fikri'},
    {'day': 'Tuesday', 'people': 'Tim B, Raka, Dinda, Fikri'},
    {'day': 'Wednesday', 'people': 'Tim B, Cahyo, Lina'},
    {'day': 'Thursday', 'people': 'Tim B, Raka, Dita'},
    {'day': 'Friday', 'people': 'Tim B, Lina, Fikri'},
  ];

  List<Map<String, String>> get filteredSchedules {
    final base = selectedShift == 'Morning' ? morningData : eveningData;
    final q = searchController.text.trim().toLowerCase();
    if (q.isEmpty) {
      return base
          .map(
            (e) => {
              'day': e['day'].toString(),
              'names': e['people'].toString(),
            },
          )
          .toList();
    }
    return base
        .where((e) {
          final day = e['day'].toString().toLowerCase();
          final people = e['people'].toString().toLowerCase();
          return day.contains(q) || people.contains(q);
        })
        .map(
          (e) => {'day': e['day'].toString(), 'names': e['people'].toString()},
        )
        .toList();
  }

  void changeShift(String s) {
    selectedShift = s;
  }
}

// Provide the same API under the name ScheduleController for views that expect it.
class ScheduleController extends PiketController {}