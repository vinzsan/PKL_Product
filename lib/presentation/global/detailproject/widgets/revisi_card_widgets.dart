import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/data/models/revisi/revisi_model.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/controllers/revisi_controller.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/widgets/components/detail_button.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/widgets/components/status_badge.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/widgets/components/task_checkbox.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/widgets/revisi_detail_bottom_sheet.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/widgets/edit_revisi_bottom_sheet.dart';

class RevisiCardWidget extends StatelessWidget {
  final RevisiModel revisi;

  const RevisiCardWidget({super.key, required this.revisi});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RevisiController>();
    final status = controller.getRevisiStatus(revisi);

    final cardColors = _getCardColors(status);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: cardColors['border']!, width: 1.2),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleWithEditIcon(context),
          const SizedBox(height: 12),
          Flexible(
            child: ClipRect(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildTasks(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _buildFooter(context, cardColors),
        ],
      ),
    );
  }

  Map<String, Color> _getCardColors(String status) {
    if (status == 'Selesai') {
      return {
        'border': const Color(0xFF4CAF50),
        'status': const Color(0xFF4CAF50),
      };
    } else if (status == 'Proses') {
      return {
        'border': const Color(0xFFFFB74D),
        'status': const Color(0xFFFF9800),
      };
    }
    return {
      'border': const Color(0xFFEF4444),
      'status': const Color(0xFFEF4444),
    };
  }

  IconData _getStatusIcon(String status) {
    return status == 'Selesai' ? Icons.check : Icons.access_time;
  }

  Widget _buildTitleWithEditIcon(BuildContext context) {
    final controller = Get.find<RevisiController>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            revisi.title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),
        GestureDetector(
          onTapDown: (details) =>
              _showMoreOptions(context, controller, details),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color.fromARGB(97, 245, 245, 245),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(Icons.more_vert, size: 20, color: Colors.grey.shade700),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildTasks() {
    final controller = Get.find<RevisiController>();
    final checkedStates = controller.getCheckedStatesFor(revisi);
    final tasksToShow = revisi.tasks.take(2).toList();
    final widgets = tasksToShow.asMap().entries.map((entry) {
      return Padding(
        padding: EdgeInsets.only(bottom: entry.key == 0 ? 4 : 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TaskCheckbox(isChecked: checkedStates[entry.key], size: 14),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                entry.value.name,
                style: const TextStyle(
                  fontSize: 9,
                  color: Colors.black87,
                  height: 1.2,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      );
    }).toList();

    if (revisi.tasks.length > 2) {
      widgets.add(
        const Padding(
          padding: EdgeInsets.only(top: 2),
          child: Text(
            '...',
            style: TextStyle(fontSize: 9, color: Colors.black54),
          ),
        ),
      );
    }

    return widgets;
  }

  Widget _buildFooter(BuildContext context, Map<String, Color> colors) {
    final controller = Get.find<RevisiController>();
    final status = controller.getRevisiStatus(revisi);

    return Row(
      children: [
        DetailButton(
          onTap: () {
            controller.prepareChecklistFor(revisi);
            _showRevisiDetailBottomSheet(context, revisi);
          },
        ),
        const Spacer(),
        StatusBadge(
          status: status,
          icon: _getStatusIcon(status),
          color: colors['status']!,
        ),
      ],
    );
  }

  void _showEditRevisiBottomSheet(
    BuildContext context,
    RevisiController controller,
  ) {
    showEditRevisiBottomSheet(context, controller, revisi);
  }

  void _showDeleteConfirmation(
    BuildContext context,
    RevisiController controller,
  ) {
    Get.dialog(
      AlertDialog(
        title: const Text('Hapus Revisi',style: TextStyle(fontWeight: FontWeight.bold),),
        content: Text(
          'Apakah Anda yakin ingin menghapus revisi "${revisi.title}"?\n',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              final index = controller.revisiList.indexOf(revisi);
              if (index != -1) {
                Get.back(); // Close dialog first
                controller.removeRevisi(index);

                Get.snackbar(
                  'Revisi Dihapus',
                  'Revisi "${revisi.title}" telah dihapus.',
                  backgroundColor: const Color.fromARGB(176, 239, 22, 22),
                  colorText: Colors.white,
                  duration: const Duration(seconds: 2),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
            ),
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showMoreOptions(
    BuildContext context,
    RevisiController controller,
    TapDownDetails details,
  ) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    showMenu(
      context: context,
      position: RelativeRect.fromRect(
        details.globalPosition & const Size(40, 40),
        Offset.zero & overlay.size,
      ),
      items: [
        PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Image.asset('assets/icon/edit1.png', width: 20, height: 20),
              const SizedBox(width: 8),
              const Text('Edit'),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Image.asset('assets/icon/hapus.png', width: 20, height: 20),
              const SizedBox(width: 8),
              const Text('Delete'),
            ],
          ),
        ),
      ],
    ).then((value) {
      if (value == 'edit') {
        _showEditRevisiBottomSheet(context, controller);
      } else if (value == 'delete') {
        _showDeleteConfirmation(context, controller);
      }
    });
  }

  void _showRevisiDetailBottomSheet(BuildContext context, RevisiModel revisi) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => RevisiDetailBottomSheet(revisi: revisi),
    );
  }
}
