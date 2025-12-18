import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';
import 'package:pkl_hummatech/presentation/global/presentasi/controllers/presentasi_controllers.dart';
import 'package:pkl_hummatech/presentation/global/presentasi/widgets/presentasi_Card_widgets.dart';

class PresentasiPage extends StatefulWidget {
  PresentasiPage({super.key});

  @override
  State<PresentasiPage> createState() => PresentasiPageState();
}

class PresentasiPageState extends State<PresentasiPage> {
  final PresentasiController controller = Get.put(PresentasiController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ FIXED: Card navigasi Riwayat Presentasi - Route yang benar
          InkWell(
            onTap: () {
              Get.toNamed(AppRoutes.RIWAYAT_PRESENTASI); // ✅ FIXED: Ganti dari PROJECT ke RIWAYAT_PRESENTASI
            },
            borderRadius: BorderRadius.circular(15),
            child: SizedBox(
              width: double.infinity,
              height: 67,
              child: Card(
                elevation: 1,
                color: const Color.fromARGB(255, 228, 233, 255),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Riwayat Presentasi",
                          style: TextStyle(
                            fontSize: 14,
                            color: Color.fromARGB(221, 0, 0, 0),
                            fontFamily: 'Inter',
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Jadwal Presentasi",
            style: TextStyle(
              fontSize: 18,
              fontFamily: 'Inter',
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // 🔹 List Presentasi dari Controller
          Expanded(
            child: ListView.builder(
              itemCount: controller.presentasiList.length,
              itemBuilder: (context, index) {
                final item = controller.presentasiList[index];

                return PresentasiCard(
                  tipe: item["tipe"]!,
                  status: item["status"]!,
                  orang: item["orang"]!,
                  tanggal: item["tanggal"]!,
                  jam: item["jam"]!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}