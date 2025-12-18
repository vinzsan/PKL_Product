import 'package:flutter/material.dart';

class TableHeaderRiwayatPresentasiWidget extends StatelessWidget {
  const TableHeaderRiwayatPresentasiWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFD4E0F0), // Warna biru muda sesuai Figma
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),
      child: Row(
        children: [
          _buildHeaderCell('Projek', 150),
          _buildHeaderCell('Hari & Tanggal', 200),
          _buildHeaderCell('Jam', 140),
          _buildHeaderCell('Metode', 100),
          _buildHeaderCell('Lokasi', 180),
          _buildHeaderCell('Status', 120),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String title, double width) {
    return SizedBox(
      width: width,
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14,
          color: Colors.black87,
        ),
      ),
    );
  }
}
