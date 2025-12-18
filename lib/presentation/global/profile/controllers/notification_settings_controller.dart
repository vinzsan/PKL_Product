import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pkl_hummatech/core/services/storage_service.dart';

class NotificationSettingsController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();
  
  // Observable notification settings
  final notifikasiUmum = true.obs;
  final suara = true.obs;
  final getar = true.obs;
  final reminderJurnal = true.obs;
  final absensi = true.obs;
  final presentasi = true.obs;
  final piketHarian = true.obs;
  final statusProjek = true.obs;

  // Storage keys
  static const String _keyNotifikasiUmum = 'notif_umum';
  static const String _keySuara = 'notif_suara';
  static const String _keyGetar = 'notif_getar';
  static const String _keyReminderJurnal = 'notif_reminder_jurnal';
  static const String _keyAbsensi = 'notif_absensi';
  static const String _keyPresentasi = 'notif_presentasi';
  static const String _keyPiketHarian = 'notif_piket_harian';
  static const String _keyStatusProjek = 'notif_status_projek';

  @override
  void onInit() {
    super.onInit();
    loadNotificationSettings();
  }

  /// ✅ LOAD SETTINGS FROM STORAGE
  void loadNotificationSettings() {
    try {
      print('');
      print('📱 ═══════════════════════════════════════════');
      print('📱 LOADING NOTIFICATION SETTINGS');
      print('📱 ═══════════════════════════════════════════');
      
      notifikasiUmum.value = _storage.getBool(_keyNotifikasiUmum) ?? true;
      suara.value = _storage.getBool(_keySuara) ?? true;
      getar.value = _storage.getBool(_keyGetar) ?? true;
      reminderJurnal.value = _storage.getBool(_keyReminderJurnal) ?? true;
      absensi.value = _storage.getBool(_keyAbsensi) ?? true;
      presentasi.value = _storage.getBool(_keyPresentasi) ?? true;
      piketHarian.value = _storage.getBool(_keyPiketHarian) ?? true;
      statusProjek.value = _storage.getBool(_keyStatusProjek) ?? true;
      
      print('✅ Settings loaded');
      print('   Notifikasi Umum: ${notifikasiUmum.value}');
      print('   Suara: ${suara.value}');
      print('   Getar: ${getar.value}');
      print('📱 ═══════════════════════════════════════════');
      print('');
    } catch (e) {
      print('❌ Load settings error: $e');
    }
  }

  /// ✅ TOGGLE NOTIFIKASI UMUM
  void toggleNotifikasiUmum(bool value) {
    notifikasiUmum.value = value;
    saveSettings();
    
    if (!value) {
      // If general notification is off, disable all
      suara.value = false;
      getar.value = false;
      reminderJurnal.value = false;
      absensi.value = false;
      presentasi.value = false;
      piketHarian.value = false;
      statusProjek.value = false;
      
      // Save all
      _storage.saveBool(_keySuara, false);
      _storage.saveBool(_keyGetar, false);
      _storage.saveBool(_keyReminderJurnal, false);
      _storage.saveBool(_keyAbsensi, false);
      _storage.saveBool(_keyPresentasi, false);
      _storage.saveBool(_keyPiketHarian, false);
      _storage.saveBool(_keyStatusProjek, false);
    }
    
    showNotification(
      value ? 'Notifikasi umum diaktifkan' : 'Notifikasi umum dinonaktifkan',
    );
  }

  void toggleSuara(bool value) {
    if (!notifikasiUmum.value) {
      showNotification('Aktifkan notifikasi umum terlebih dahulu');
      return;
    }
    suara.value = value;
    saveSettings();
    showNotification(value ? 'Suara diaktifkan' : 'Suara dinonaktifkan');
  }

  void toggleGetar(bool value) {
    if (!notifikasiUmum.value) {
      showNotification('Aktifkan notifikasi umum terlebih dahulu');
      return;
    }
    getar.value = value;
    saveSettings();
    showNotification(value ? 'Getar diaktifkan' : 'Getar dinonaktifkan');
  }

  void toggleReminderJurnal(bool value) {
    if (!notifikasiUmum.value) {
      showNotification('Aktifkan notifikasi umum terlebih dahulu');
      return;
    }
    reminderJurnal.value = value;
    saveSettings();
    showNotification(
      value ? 'Reminder jurnal diaktifkan' : 'Reminder jurnal dinonaktifkan',
    );
  }

  void toggleAbsensi(bool value) {
    if (!notifikasiUmum.value) {
      showNotification('Aktifkan notifikasi umum terlebih dahulu');
      return;
    }
    absensi.value = value;
    saveSettings();
    showNotification(
      value ? 'Notifikasi absensi diaktifkan' : 'Notifikasi absensi dinonaktifkan',
    );
  }

  void togglePresentasi(bool value) {
    if (!notifikasiUmum.value) {
      showNotification('Aktifkan notifikasi umum terlebih dahulu');
      return;
    }
    presentasi.value = value;
    saveSettings();
    showNotification(
      value ? 'Notifikasi presentasi diaktifkan' : 'Notifikasi presentasi dinonaktifkan',
    );
  }

  void togglePiketHarian(bool value) {
    if (!notifikasiUmum.value) {
      showNotification('Aktifkan notifikasi umum terlebih dahulu');
      return;
    }
    piketHarian.value = value;
    saveSettings();
    showNotification(
      value ? 'Notifikasi piket harian diaktifkan' : 'Notifikasi piket harian dinonaktifkan',
    );
  }

  void toggleStatusProjek(bool value) {
    if (!notifikasiUmum.value) {
      showNotification('Aktifkan notifikasi umum terlebih dahulu');
      return;
    }
    statusProjek.value = value;
    saveSettings();
    showNotification(
      value ? 'Notifikasi status projek diaktifkan' : 'Notifikasi status projek dinonaktifkan',
    );
  }

  /// ✅ SAVE ALL SETTINGS TO STORAGE
  void saveSettings() {
    try {
      _storage.saveBool(_keyNotifikasiUmum, notifikasiUmum.value);
      _storage.saveBool(_keySuara, suara.value);
      _storage.saveBool(_keyGetar, getar.value);
      _storage.saveBool(_keyReminderJurnal, reminderJurnal.value);
      _storage.saveBool(_keyAbsensi, absensi.value);
      _storage.saveBool(_keyPresentasi, presentasi.value);
      _storage.saveBool(_keyPiketHarian, piketHarian.value);
      _storage.saveBool(_keyStatusProjek, statusProjek.value);
      
      print('✅ Notification settings saved');
    } catch (e) {
      print('❌ Save settings error: $e');
    }
  }

  void showNotification(String message) {
    Get.snackbar(
      'Pengaturan Disimpan',
      message,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
      backgroundColor: Colors.black87,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }
}