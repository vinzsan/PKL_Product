import 'package:flutter/material.dart';
import 'package:pkl_hummatech/data/models/riwayat_presentasi/riwayat_presentasi_models.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/widgets/method_badge_widgets.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/widgets/status_badge_widgets.dart';

class TableRowRiwayatPresentasiWidget extends StatelessWidget {
  final RiwayatPresentasiModel item;

  const TableRowRiwayatPresentasiWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildCenteredCell(item.project, 150),
          _buildCenteredCell(item.date, 200),
          _buildCenteredCell(item.time, 140),
          SizedBox(
            width: 100,
            child: MethodBadgeRiwayatPresentasiWidget(text: item.method),
          ),
          _buildCenteredCell(item.location, 180),
          SizedBox(
            width: 120,
            child: StatusBadgeRiwayatPresentasiWidget(text: item.status),
          ),
        ],
      ),
    );
  }

  Widget _buildCell(String text, double width) {
    return SizedBox(
      width: width,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          color: Colors.black87,
          fontWeight: FontWeight.w400,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildCenteredCell(String text, double width) {
    return SizedBox(
      width: width,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 13,
          color: Colors.black87,
          fontWeight: FontWeight.w400,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
