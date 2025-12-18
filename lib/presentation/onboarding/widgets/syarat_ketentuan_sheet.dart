import 'package:flutter/material.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/shared/widgets/buttons/buttonputih.dart';

class SyaratKetentuanSheet extends StatelessWidget {
  final VoidCallback onSetuju;

  const SyaratKetentuanSheet({
    super.key,
    required this.onSetuju,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.5,
      maxChildSize: 0.75,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              // Handle bar
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 16),
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              
              // Title
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Syarat dan Ketentuan PKL Hummatech',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Introduction
                      const Text(
                        'Dengan menggunakan aplikasi ini, Anda setuju dengan semua poin di bawah ini.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                          height: 1.5,
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Point 1
                      _buildPoint(
                        '1. Pendaftaran dan Akun:',
                        [
                          'Anda harus mendaftar dengan informasi yang benar dan lengkap.',
                          'Anda bertanggung jawab penuh atas keamanan akun dan semua aktivitas di dalamnya.',
                        ],
                      ),
                      
                      const SizedBox(height: 12),
                      
                      // Point 2
                      _buildPoint(
                        '2. Privasi Data:',
                        [
                          'Kami akan menjaga kerahasiaan data pribadi Anda sesuai dengan kebijakan privasi kami.',
                          'Anda tetap bertanggung jawab untuk menjaga keamanan informasi akun Anda sendiri.',
                        ],
                      ),
                      
                      const SizedBox(height: 12),
                      
                      // Point 3
                      _buildPoint(
                        '3. Perubahan Ketentuan:',
                        [
                          'Kami dapat mengubah syarat dan ketentuan ini kapan saja. Dengan terus menggunakan aplikasi, Anda dianggap menyetujui perubahan tersebut.',
                        ],
                      ),
                      
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              
              // Button Setuju
              Container(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: Buttonputih(
                    onPressed: onSetuju,
                    text: 'Setuju',
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPoint(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '• ',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
}