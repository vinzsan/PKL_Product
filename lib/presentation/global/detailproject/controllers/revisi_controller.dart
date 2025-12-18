import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/data/models/revisi/revisi_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RevisiController extends GetxController {
  // ===================================
  //    STATE MANAGEMENT
  // ===================================
  final revisiList = <RevisiModel>[].obs;
  final tempRevisi = <String>[].obs;
  final checkedItems = <bool>[].obs;

  // ===================================
  //    CONTROLLERS
  // ===================================
  final TextEditingController textController = TextEditingController();
  final TextEditingController editTextController = TextEditingController();

  // ===================================
  //    PERSISTENCE
  // ===================================
  SharedPreferences? _prefs;
  String? _currentRevisiKey;

  @override
  void onInit() {
    super.onInit();
    _initializeData();
  }

  @override
  void onReady() {
    super.onReady();
    _initPrefs();
  }

  Future<void> _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
  }

  @override
  void dispose() {
    textController.dispose();
    editTextController.dispose();
    super.dispose();
  }

  // ===================================
  //    DATA INITIALIZATION
  // ===================================
  void _initializeData() {
    revisiList.value = [
      const RevisiModel(
        title: 'Revisi Ke - 7',
        isCompleted: false,
        tasks: [
          TaskModel(name: 'Tambah animasi lanjutan', isChecked: false),
          TaskModel(name: 'Design terlalu kaku', isChecked: false),
        ],
      ),
      const RevisiModel(
        title: 'Revisi Ke - 6',
        isCompleted: false,
        tasks: [
          TaskModel(name: 'Tambah animasi lanjutan', isChecked: false),
          TaskModel(name: 'Design terlalu kaku', isChecked: true),
        ],
      ),
      const RevisiModel(
        title: 'Revisi Ke - 1',
        isCompleted: true,
        tasks: [
          TaskModel(name: 'Tambah animasi lanjutan', isChecked: true),
          TaskModel(name: 'Design terlalu kaku', isChecked: true),
        ],
      ),
    ];
  }

  // ===================================
  //    HELPER METHODS
  // ===================================
  List<bool> getCheckedStatesFor(RevisiModel revisi) {
    if (_prefs == null) {
      return List.filled(revisi.tasks.length, false);
    }
    String key = revisi.title.replaceAll(' ', '_').replaceAll('-', '_');
    return List.generate(
      revisi.tasks.length,
      (i) => _prefs!.getBool('${key}_task_$i') ?? false,
    );
  }

  String getRevisiStatus(RevisiModel revisi) {
    if (revisi.isCompleted) return 'Selesai';
    final checked = getCheckedStatesFor(revisi);
    if (checked.any((c) => c)) return 'Proses';
    return 'Belum Selesai';
  }

  String formatToday() {
    final now = DateTime.now();
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }

  // ===================================
  //    REVISI MANAGEMENT
  // ===================================
  void addRevisi() {
    final text = textController.text.trim();
    if (text.isEmpty) return;

    tempRevisi.add(text);
    textController.clear();
    update();
  }

  void saveRevisiToMainList() {
    if (tempRevisi.isEmpty) return;

    final nextNumber = revisiList.length + 1;

    revisiList.insert(
      0,
      RevisiModel(
        title: 'Revisi Ke - $nextNumber',
        isCompleted: false,
        tasks: tempRevisi
            .map((e) => TaskModel(name: e, isChecked: false))
            .toList(),
      ),
    );

    tempRevisi.clear();
    update();
  }

  void removeRevisi(int index) {
    if (index >= 0 && index < revisiList.length) {
      revisiList.removeAt(index);
      update();
    }
  }

  // ===================================
  //    CHECKLIST MANAGEMENT
  // ===================================
  void prepareChecklistFor(RevisiModel revisi) {
    _currentRevisiKey = revisi.title.replaceAll(' ', '_').replaceAll('-', '_');
    checkedItems.value = List.generate(
      revisi.tasks.length,
      (i) => _loadCheckState(i) ?? false,
    );
  }

  bool? _loadCheckState(int index) {
    if (_currentRevisiKey == null || _prefs == null) return null;
    return _prefs!.getBool('${_currentRevisiKey}_task_$index');
  }

  void _saveCheckState(int index, bool value) {
    if (_currentRevisiKey == null || _prefs == null) return;
    _prefs!.setBool('${_currentRevisiKey}_task_$index', value);
  }

  void toggleCheckItem(int index) {
    if (index >= 0 && index < checkedItems.length) {
      checkedItems[index] = !checkedItems[index];
      _saveCheckState(index, checkedItems[index]);
      checkedItems.refresh();
      update();
    }
  }

  // ===================================
  //    EDIT REVISI METHODS
  // ===================================
  void prepareEditRevisi(RevisiModel revisi) {
    editTextController.clear();
    tempRevisi.clear();

    // Load all existing revision items into the text field
    final allRevisiText = revisi.tasks.map((task) => task.name).join('\n');

    editTextController.text = allRevisiText;
    tempRevisi.addAll(revisi.tasks.map((task) => task.name));
  }

  void saveEditedRevisi(RevisiModel revisi) {
    final text = editTextController.text.trim();
    if (text.isEmpty) return;

    // Split by lines and filter empty lines
    final lines = text
        .split('\n')
        .where((line) => line.trim().isNotEmpty)
        .map((line) => line.trim())
        .toList();

    if (lines.isEmpty) return;

    final index = revisiList.indexOf(revisi);
    if (index != -1) {
      final updatedRevisi = RevisiModel(
        title: revisi.title,
        isCompleted: revisi.isCompleted,
        tasks: lines.map((e) => TaskModel(name: e, isChecked: false)).toList(),
      );

      revisiList[index] = updatedRevisi;
      editTextController.clear();
      update();
    }
  }
}
