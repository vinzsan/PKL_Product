import 'package:flutter/material.dart';

class PresentasiCard extends StatelessWidget {
  final String tipe;
  final String status;
  final String orang;
  final String tanggal;
  final String jam;

  const PresentasiCard({
    super.key,
    required this.tipe,
    required this.status,
    required this.orang,
    required this.tanggal,
    required this.jam,
  });

  bool get isScheduled => status == "Dijadwalkan";
  bool get isFinished => status == "Selesai";

  // ⭐ Warna background card berdasarkan STATUS
  Color getCardColor() {
    if (isScheduled) return const Color(0xFFFFE1CB); // pink
    if (isFinished) return const Color(0xFFADFFCB); // hijau telur asin
    return Colors.grey.shade100;
  }

  // ⭐ Warna badge status
  Color getStatusColor() {
    if (isScheduled) return const Color(0xFFE6735E); // merah tua
    if (isFinished) return const Color(0xFF3BAA66); // hijau gelap
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: getCardColor(),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    tipe,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // BADGE
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: getStatusColor(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      status,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // INFO
              Row(
                children: [
                  Expanded(child: _info(Icons.people, orang)),
                  Expanded(child: _info(Icons.calendar_today, tanggal)),
                  Expanded(child: _info(Icons.access_time, jam)),
                ],
              ),

              const SizedBox(height: 16),

              // BUTTON
              SizedBox(
                width: double.infinity,
                height: 42,
                child: OutlinedButton(
                  onPressed: isFinished ? null : () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: isFinished ? Colors.grey.shade400 : Colors.blue,
                      width: 1.5,
                    ),
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    isFinished ? "Presentasi Kadaluarsa" : "Pilih Presentasi",
                    style: TextStyle(
                      color: isFinished ? Colors.grey : Colors.blue,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _info(IconData icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 14, color: Colors.black),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(color: Colors.black, fontSize: 10),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}