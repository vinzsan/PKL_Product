import 'package:flutter/material.dart';

class NoResultsSection extends StatelessWidget {
  const NoResultsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search,
              size: 80,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 24),
            const Text(
              'No Results Found!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700, // ✅ BOLD SEPERTI FIGMA
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try a similar word or something\nmore general.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500, // ✅ MEDIUM
                color: const Color.fromARGB(255, 0, 0, 0),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}