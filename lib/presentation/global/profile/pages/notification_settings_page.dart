import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notification_settings_controller.dart';
import '../widgets/notification_toggle_widget.dart';

class NotificationSettingsPage extends StatelessWidget {
  const NotificationSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationSettingsController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Pengaturan Notifikasi',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w600,
            color: Color(0xFF0066FF),
          ),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(
              Icons.notifications_outlined,
              color: Colors.black,
              size: 24,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 32),
            // Divider line - sesuai Figma
            Container(
              width: 342,
              height: 1,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 24),
            
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  Obx(() => NotificationToggleWidget(
                        title: 'Notifikasi Umum',
                        isEnabled: controller.notifikasiUmum.value,
                        onChanged: controller.toggleNotifikasiUmum,
                      )),
                  _buildDivider(),
                  
                  Obx(() => NotificationToggleWidget(
                        title: 'Suara',
                        isEnabled: controller.suara.value,
                        onChanged: controller.toggleSuara,
                      )),
                  _buildDivider(),
                  
                  Obx(() => NotificationToggleWidget(
                        title: 'Getar',
                        isEnabled: controller.getar.value,
                        onChanged: controller.toggleGetar,
                      )),
                  _buildDivider(),
                  
                  Obx(() => NotificationToggleWidget(
                        title: 'Reminder Jurnal',
                        isEnabled: controller.reminderJurnal.value,
                        onChanged: controller.toggleReminderJurnal,
                      )),
                  _buildDivider(),
                  
                  Obx(() => NotificationToggleWidget(
                        title: 'Absensi',
                        isEnabled: controller.absensi.value,
                        onChanged: controller.toggleAbsensi,
                      )),
                  _buildDivider(),
                  
                  Obx(() => NotificationToggleWidget(
                        title: 'Presentasi',
                        isEnabled: controller.presentasi.value,
                        onChanged: controller.togglePresentasi,
                      )),
                  _buildDivider(),
                  
                  Obx(() => NotificationToggleWidget(
                        title: 'Piket Harian',
                        isEnabled: controller.piketHarian.value,
                        onChanged: controller.togglePiketHarian,
                      )),
                  _buildDivider(),
                  
                  Obx(() => NotificationToggleWidget(
                        title: 'Status Projek',
                        isEnabled: controller.statusProjek.value,
                        onChanged: controller.toggleStatusProjek,
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 342,
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      color: Colors.grey[300],
    );
  }
}