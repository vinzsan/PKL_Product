import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/controllers/riwayat_presentasi_controllers.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/widgets/filter_bar_widgets.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/views/pagination_views.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/views/table_header_views.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/widgets/table_row_views.dart';

class RiwayatPresentasiPage extends StatefulWidget {
  const RiwayatPresentasiPage({super.key});

  @override
  State<RiwayatPresentasiPage> createState() => _RiwayatPresentasiPageState();
}

class _RiwayatPresentasiPageState extends State<RiwayatPresentasiPage> {
  late final RiwayatPresentasiController _controller;

  @override
  void initState() {
    super.initState();
    _controller = RiwayatPresentasiController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FilterBarRiwayatPresentasiWidget(controller: _controller),
              const SizedBox(height: 20),
              Expanded(child: _buildTable()),
              const SizedBox(height: 16),
              PaginationRiwayatPresentasiWidget(controller: _controller),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text(
        'Riwayat Presentasi',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xFF2563EB),
        ),
      ),
    );
  }

  Widget _buildTable() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            if (_controller.paginatedData.isEmpty) {
              return _buildEmptyState();
            }

            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const TableHeaderRiwayatPresentasiWidget(),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: _controller.paginatedData
                            .map((item) => TableRowRiwayatPresentasiWidget(item: item))
                            .toList(),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'Tidak ada data',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Coba ubah filter pencarian',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}