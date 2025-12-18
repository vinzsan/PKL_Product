
import 'package:flutter/material.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/pages/bukti_absen_page.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/views/description_views.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/views/detail_header.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/widgets/ghost_button.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/widgets/primary_button.dart';

class DetailAbsenPage extends StatefulWidget {
  const DetailAbsenPage({super.key});

  @override
  State<DetailAbsenPage> createState() => _DetailAbsenPageState();
}

class _DetailAbsenPageState extends State<DetailAbsenPage> {
  late final TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    _descController = TextEditingController(
      text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
          'Suspendisse eu risus convallis, viverra nunc ut, feugiat libero. '
          'Integer rhoncus mauris mi, quis viverra sem pulvinar vel.',
    );
  }

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(color: Colors.grey, height: 20),
            const DetailHeaderView(
              imageUrl: 'https://picsum.photos/800/400',
            ),
            const SizedBox(height: 42),
            DescriptionView(
              controller: _descController,
              label: 'Deskripsi Kegiatan',
              minWords: 150,
              readOnly: false,
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              text: 'EDIT',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Mode edit (demo)')),
                );
              },
            ),
            const SizedBox(height: 42),
            GhostButton(
              text: 'BACK TO ABSEN',
              onPressed: () => BuktiAbsenPage(),
            ),
            const SizedBox(height: 42),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      leading: const BackButton(),
      title: const Text(
        'Detail Absen',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none),
          onPressed: () {},
        )
      ],
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.black,
      elevation: 0,
    );
  }
}
