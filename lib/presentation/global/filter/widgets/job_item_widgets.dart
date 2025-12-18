import 'package:flutter/material.dart';

class JobItem extends StatelessWidget {
  final String title;
  final String applicants;

  const JobItem({super.key, required this.title, required this.applicants});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(child: _buildJobDetails()),
          const SizedBox(width: 12),
          _buildCompanyLogo(),
        ],
      ),
    );
  }

  Widget _buildJobDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 21,
          decoration: BoxDecoration(
            color: const Color(0xFFA0E7E5).withOpacity(0.5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Center(
            child: Text(
              'Active',
              style: TextStyle(
                fontFamily: 'PublicSans',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: Color(0xFF0B3C49),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'PublicSans',
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Color(0xFF121417),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          applicants,
          style: const TextStyle(
            fontFamily: 'PublicSans',
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: Color(0xFF637D87),
          ),
        ),
      ],
    );
  }

  Widget _buildCompanyLogo() {
    return Container(
      width: 130,
      height: 70,
      decoration: BoxDecoration(
        color: const Color(0xFF58D0FF).withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Image.asset(
          'assets/images/hummasoft.png',
          width: 46,
          height: 46,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.business,
                size: 24,
                color: Color(0xFF0D5EF4),
              ),
            );
          },
        ),
      ),
    );
  }
}
