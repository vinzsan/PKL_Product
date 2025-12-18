import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/mainapproved/piket/controllers/piket_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/piket/views/evening_view.dart';
import 'package:pkl_hummatech/presentation/mainapproved/piket/views/morning_view.dart';
import 'package:pkl_hummatech/presentation/mainapproved/piket/widgets/morning_evening_widgets.dart';
import 'package:pkl_hummatech/presentation/mainapproved/piket/widgets/search_field_widgets.dart';
import 'package:pkl_hummatech/shared/widgets/navigation/ApprovedBottomNav.dart';

class PiketPage extends StatefulWidget {
  const PiketPage({super.key});

  @override
  State<PiketPage> createState() => _PicketPageState();
}

class _PicketPageState extends State<PiketPage> {
  int tabIndex = 0;

  final controller = PiketController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Column(
        children: [
          _header(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: SearchField(),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: MorningEveningTab(
              index: tabIndex,
              onTap: (i) => setState(() => tabIndex = i),
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: tabIndex == 0
                  ? MorningView(data: controller.morningData)
                  : EveningView(data: controller.eveningData),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 20, left: 16, right: 20, bottom: 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0072FF), Color(0xFF3BD2FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 0,
            color: Color(0xFF0072FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
          Text(
            "Jadwal Piket",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Periksa Jadwal Piket Kantor Anda",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}