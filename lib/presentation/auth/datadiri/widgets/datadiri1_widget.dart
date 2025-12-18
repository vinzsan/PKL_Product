import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/utils/theme/app_colors.dart';
import 'package:pkl_hummatech/core/utils/theme/app_text_styles.dart';
import '../controllers/datadiri_controller.dart';

class Datadiri1Widget extends StatelessWidget {
  Datadiri1Widget({super.key});
  
  final controller = Get.find<DatadiriController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Form(
        key: controller.formKeyDatadiri1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            
            // NAMA
            _buildLabel('Nama'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: controller.namaController,
              hint: 'Nama lengkap',
              validator: controller.validateNama,
            ),
            
            const SizedBox(height: 18),
            
            // ALAMAT
            _buildLabel('Alamat'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: controller.alamatController,
              hint: 'Masukan alamat',
              validator: controller.validateAlamat,
            ),
            
            const SizedBox(height: 18),
            
            // NO. HP
            _buildLabel('No. Hp'),
            const SizedBox(height: 8),
            _buildPhoneField(),
            
            const SizedBox(height: 18),
            
            // SEKOLAH
            _buildLabel('Sekolah'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: controller.sekolahController,
              hint: 'Sekolah / Universitas',
              validator: controller.validateSekolah,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: AppTextStyles.h3.copyWith(fontSize: 15),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: AppTextStyles.body,
      decoration: _inputDecoration(hint),
      validator: validator,
    );
  }

  Widget _buildPhoneField() {
    return TextFormField(
      controller: controller.noHpController,
      keyboardType: TextInputType.phone,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: AppTextStyles.body,
      decoration: _inputDecoration('').copyWith(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 12, right: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 28,
                height: 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  image: const DecorationImage(
                    image: NetworkImage('https://flagcdn.com/w40/id.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '+62',
                style: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
      validator: controller.validateNoHp,
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTextStyles.body.copyWith(
        color: AppColors.textSecondary.withOpacity(0.5),
      ),
      filled: true,
      fillColor: AppColors.surface,
      border: _border(AppColors.textSecondary.withOpacity(0.3)),
      enabledBorder: _border(AppColors.textSecondary.withOpacity(0.3)),
      focusedBorder: _border(AppColors.primary, width: 2),
      errorBorder: _border(AppColors.error),
      focusedErrorBorder: _border(AppColors.error, width: 2),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      errorStyle: const TextStyle(fontSize: 11, color: AppColors.error, height: 0.8),
    );
  }

  OutlineInputBorder _border(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}