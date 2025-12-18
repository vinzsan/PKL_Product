import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/controllers/absen_controllers.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/views/description_views.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/views/upload_views.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/widgets/ghost_button.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/widgets/primary_button.dart';

class BuktiAbsenPage extends StatefulWidget {
  const BuktiAbsenPage({super.key});

  @override
  State<BuktiAbsenPage> createState() => _BuktiAbsenPageState();
}

class _BuktiAbsenPageState extends State<BuktiAbsenPage> {
  late final AbsenController _controller;
  late final TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    _controller = AbsenController();
    _descController = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    _descController.dispose();
    super.dispose();
  }

  // ===================================
  //    HANDLERS
  // ===================================
  Future<void> _handlePickImage() async {
    try {
      await _controller.pickImage();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    }
  }

  void _handleSave() {
    if (!_controller.isDescriptionValid(minWords: 1)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Deskripsi minimal 1 kata')),
      );
      return;
    }

    if (_controller.pickedImageBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Silakan upload gambar dulu')),
      );
      return;
    }

    // TODO: Implement save to API
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tersimpan (demo)')),
    );
  }

  // ===================================
  //    BUILD
  // ===================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(height: 20),
                _buildUploadSection(),
                const SizedBox(height: 24),
                _buildDescriptionSection(),
                const SizedBox(height: 24),
                _buildSaveButton(),
                const SizedBox(height: 32),
                _buildBackButton(),
              ],
            );
          },
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.maybePop(context),
      ),
      title: const Text(
        'Bukti Absen',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.black,
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none),
          onPressed: () {},
        )
      ],
    );
  }

  Widget _buildUploadSection() {
    return GestureDetector(
      onTap: _handlePickImage,
      child: UploadView(
        imageBytes: _controller.pickedImageBytes,
        onClear: _controller.clearImage,
      ),
    );
  }

  Widget _buildDescriptionSection() {
    return DescriptionView(
      controller: _descController,
      label: 'Deskripsi Absen',
      minWords: 150,
      onChanged: (text) => _controller.description = text,
    );
  }

  Widget _buildSaveButton() {
    return Center(
      child: SizedBox(
        width: 240,
        height: 45,
        child: PrimaryButton(
          text: 'SIMPAN',
          onPressed: _handleSave,
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return Center(
      child: SizedBox(
        width: 240,
        height: 45,
        child: GhostButton(
          text: 'BACK TO ABSEN',
          onPressed: () => Navigator.maybePop(context),
        ),
      ),
    );
  }
}