import 'package:flutter/material.dart';

class SearchTextField extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onSubmitted;

  const SearchTextField({
    super.key,
    required this.controller,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Hapus warna background abu jadi transparan
      // color: const Color(0xFFF5F5F5),  // HAPUS ATAU GANTI WARNA JADI TRANSPARAN
      decoration: BoxDecoration(
        color: Colors.transparent, // buat background transparan
        borderRadius: BorderRadius.circular(12),
        border: Border.all( // tambahkan border box/bingkai kotak
          color: Colors.grey.shade400,
          width: 1.0,
        ),
      ),
      child: TextField(
        controller: controller,
        onSubmitted: onSubmitted,
        decoration: InputDecoration(
          hintText: 'Search for jobs...',
          hintStyle: TextStyle(
            color: Colors.grey[400],
            fontSize: 16,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: Colors.grey[400],
            size: 24,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              Icons.mic_none,
              color: Colors.grey[400],
              size: 24,
            ),
            onPressed: () {
              // Handle voice search
            },
          ),
          border: InputBorder.none, // hilangkan border internal TextField supaya bid border container terlihat jelas
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
        style: const TextStyle(
          fontSize: 16,
          color: Colors.black,
        ),
      ),
    );
  }
}