import 'package:flutter/material.dart';

class LoadinglowonganWidget extends StatelessWidget {
  const LoadinglowonganWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: Color(0xFF2563EB),
      ),
    );
  }
}