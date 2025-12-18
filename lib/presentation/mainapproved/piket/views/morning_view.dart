import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/mainapproved/piket/widgets/piket_Card_widgets.dart';

class MorningView extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  const MorningView({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 12),
      itemCount: data.length,
      itemBuilder: (context, index) {
        return PiketCard(
          day: data[index]["day"],
          people: data[index]["people"],
        );
      },
    );
  }
}