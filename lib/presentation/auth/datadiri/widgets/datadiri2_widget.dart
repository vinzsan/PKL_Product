import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/datadiri_controller.dart';

class Datadiri2Widget extends StatelessWidget {
  Datadiri2Widget({super.key});
  
  final controller = Get.find<DatadiriController>();

  final List<String> jurusanList = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Manajemen',
    'Akuntansi',
    'Desain Grafis',
  ];

  final List<String> jeniskelaminList = ['L', 'P'];

  @override
  Widget build(BuildContext context) {
    final tempatLahirController = TextEditingController();
    final tanggalLahirController = TextEditingController();
    final nisnController = TextEditingController();

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Form(
        key: controller.formKeyDatadiri2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            
            // ROW: TEMPAT LAHIR & TANGGAL LAHIR
            Row(
              children: [
                Expanded(
                  child: _buildTempatLahir(tempatLahirController),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTanggalLahir(tanggalLahirController, context),
                ),
              ],
            ),
            
            const SizedBox(height: 18),
            
            // ✅ NISN - SIMPLE INPUT (NO COUNTER)
            _buildLabel('NISN / NIM'),
            const SizedBox(height: 8),
            _buildNISNField(nisnController),
            
            const SizedBox(height: 18),
            
            // JENIS KELAMIN
            _buildLabel('Jenis Kelamin'),
            const SizedBox(height: 8),
            _buildGenderDropdown(),
            
            const SizedBox(height: 18),
            
            // JURUSAN
            _buildLabel('Jurusan'),
            const SizedBox(height: 8),
            _buildJurusanDropdown(),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Color(0xFF2C3E50),
      ),
    );
  }

  Widget _buildTempatLahir(TextEditingController tempatController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Tempat Lahir'),
        const SizedBox(height: 8),
        _buildTextField(
          controller: tempatController,
          hint: 'Masukan tempat lahir',
          onChanged: controller.onTempatLahirChanged,
          validator: controller.validateTempatLahir,
        ),
      ],
    );
  }

  Widget _buildTanggalLahir(
    TextEditingController tanggalController,
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Tanggal Lahir'),
        const SizedBox(height: 8),
        TextFormField(
          controller: tanggalController,
          readOnly: true,
          style: const TextStyle(fontSize: 14, color: Color(0xFF2C3E50)),
          decoration: _inputDecoration('Tanggal Lahir').copyWith(
            suffixIcon: const Icon(
              Icons.calendar_today,
              color: Color(0xFF0066FF),
              size: 18,
            ),
          ),
          validator: controller.validateTanggalLahir,
          onTap: () => _selectDate(context, tanggalController),
        ),
      ],
    );
  }

  // ✅ NISN Field - SIMPLE, NO EXTRA TEXT
  Widget _buildNISNField(TextEditingController nisnController) {
    return TextFormField(
      controller: nisnController,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(20), // Max 20 digits
      ],
      style: const TextStyle(fontSize: 14, color: Color(0xFF2C3E50)),
      decoration: _inputDecoration('Masukkan NISN/NIM'),
      onChanged: controller.onNisnChanged,
      validator: controller.validateNISN,
    );
  }

  Future<void> _selectDate(
    BuildContext context,
    TextEditingController tanggalController,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF0066FF),
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      final formatted = '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      tanggalController.text = formatted;
      controller.onTanggalLahirChanged(formatted);
    }
  }

  Widget _buildGenderDropdown() {
    return Obx(() => DropdownButtonFormField<String>(
          decoration: _inputDecoration('Pilih Jenis Kelamin'),
          value: controller.jeniskelamin.value.isEmpty 
              ? null 
              : controller.jeniskelamin.value,
          icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF666666)),
          style: const TextStyle(fontSize: 14, color: Color(0xFF2C3E50)),
          dropdownColor: Colors.white,
          items: jeniskelaminList
              .map((gender) => DropdownMenuItem(
                    value: gender,
                    child: Text(gender == 'L' ? 'Laki-laki' : 'Perempuan'),
                  ))
              .toList(),
          onChanged: (value) {
            if (value != null) {
              controller.onJeniskelaminChanged(value);
            }
          },
          validator: controller.validateJenisKelamin,
        ));
  }

  Widget _buildJurusanDropdown() {
    return Obx(() => DropdownButtonFormField<String>(
          decoration: _inputDecoration('Pilih Jurusan'),
          value: controller.jurusan.value.isEmpty 
              ? null 
              : controller.jurusan.value,
          icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF666666)),
          style: const TextStyle(fontSize: 14, color: Color(0xFF2C3E50)),
          dropdownColor: Colors.white,
          items: jurusanList
              .map((jurusan) => DropdownMenuItem(
                    value: jurusan,
                    child: Text(jurusan),
                  ))
              .toList(),
          onChanged: (value) {
            if (value != null) {
              controller.onJurusanChanged(value);
            }
          },
          validator: controller.validateJurusan,
        ));
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required Function(String) onChanged,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 14, color: Color(0xFF2C3E50)),
      decoration: _inputDecoration(hint),
      onChanged: onChanged,
      validator: validator,
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
      filled: true,
      fillColor: Colors.white,
      border: _border(const Color(0xFFBDBDBD)),
      enabledBorder: _border(const Color(0xFFBDBDBD)),
      focusedBorder: _border(const Color(0xFF0066FF), width: 2),
      errorBorder: _border(Colors.red),
      focusedErrorBorder: _border(Colors.red, width: 2),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      errorStyle: const TextStyle(fontSize: 10, color: Colors.red, height: 0.8),
    );
  }

  OutlineInputBorder _border(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}