import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/global/filter/widgets/job_item_widgets.dart';

class JobsList extends StatelessWidget {
  final List<Map<String, String>> data;

  const JobsList({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: data.isEmpty
          ? const Center(
              child: Text(
                'No results found',
                style: TextStyle(
                  fontFamily: 'PublicSans',
                  fontSize: 16,
                  color: Color(0xFF637D87),
                ),
              ),
            )
          : ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final job = data[index];
                return JobItem(
                  title: job['title']!,
                  applicants: job['applicants']!,
                );
              },
            ),
    );
  }
}