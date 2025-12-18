import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/controllers/revisi_controller.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/widgets/add_revisi_bottom_sheet.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/widgets/header_widget.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/widgets/revisi_card_widgets.dart';

class RevisiProjectPage extends StatefulWidget {
  const RevisiProjectPage({Key? key}) : super(key: key);

  @override
  State<RevisiProjectPage> createState() => _RevisiProjectPageState();
}

class _RevisiProjectPageState extends State<RevisiProjectPage> {
  late final RevisiController _controller;

  // ===================================
  //    CONSTANTS
  // ===================================
  static const double _appBarHeight = 80.0;
  static const double _appBarTopPadding = 50.0;
  static const int _gridCrossAxisCount = 2;
  static const double _gridSpacing = 15.0;
  static const double _gridAspectRatio = 1.16;
  static const double _fabSize = 65.0;

  @override
  void initState() {
    super.initState();
    _controller = Get.put(RevisiController());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ===================================
  //    BUILD METHOD
  // ===================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: _buildAppBar(),
      body: _buildBody(),
      floatingActionButton: _buildFAB(),
    );
  }

  // ===================================
  //    APP BAR
  // ===================================
  PreferredSize _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(_appBarHeight),
      child: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        flexibleSpace: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(
              top: _appBarTopPadding,
              left: 8,
              right: 8,
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Get.back(),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      'Revisi',
                      style: TextStyle(
                        color: Color(0xFF1976D2),
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ===================================
  //    BODY
  // ===================================
  Widget _buildBody() {
    return Column(
      children: [
        const HeaderWidget(),
        Expanded(
          child: GetBuilder<RevisiController>(
            init: _controller,
            builder: (_) => _buildGrid(),
          ),
        ),
      ],
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _gridCrossAxisCount,
        crossAxisSpacing: _gridSpacing,
        mainAxisSpacing: _gridSpacing,
        childAspectRatio: _gridAspectRatio,
      ),
      itemCount: _controller.revisiList.length,
      itemBuilder: (_, index) =>
          RevisiCardWidget(revisi: _controller.revisiList[index]),
    );
  }

  // ===================================
  //    FLOATING ACTION BUTTON
  // ===================================
  Widget _buildFAB() {
    return SizedBox(
      width: _fabSize,
      height: _fabSize,
      child: FloatingActionButton(
        onPressed: () => showAddRevisiBottomSheet(context, _controller),
        backgroundColor: const Color(0xFF1976D2),
        elevation: 6,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 32, color: Colors.white),
      ),
    );
  }
}
