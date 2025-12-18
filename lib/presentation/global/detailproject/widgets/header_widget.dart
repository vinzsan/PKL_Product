import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  final bool isBlurred;

  const HeaderWidget({Key? key, this.isBlurred = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE1CB),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 8),
          _buildProgressBar(),
          _buildProgressInfo(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tahap Dasar',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              Text(
                'Semangat! Kerjakan semua revisi',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
        Icon(
          Icons.access_time_rounded,
          color: isBlurred ? const Color(0xFFFFE1CB) : const Color(0xFFFF9F43),
          size: 50,
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: LinearProgressIndicator(
        value: 0.7,
        backgroundColor:
            isBlurred ? const Color(0xFFFFE1CB) : const Color(0xFFFFFFFF),
        valueColor: AlwaysStoppedAnimation<Color>(
          isBlurred ? const Color(0xFFBF9270) : const Color(0xFFFF9800),
        ),
        minHeight: 3,
      ),
    );
  }

  Widget _buildProgressInfo() {
    return Row(
      children: [
        Text(
          'Proses',
          style: TextStyle(
            fontSize: 11,
            color: isBlurred ? const Color(0xFFBF9270) : const Color(0xFFFF9800),
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        Text(
          '70%',
          style: TextStyle(
            fontSize: 11,
            color: isBlurred ? const Color(0xFFBF9270) : const Color(0xFFFF9800),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}