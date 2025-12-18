import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/auth/register/controllers/register_controller.dart';
import 'package:pkl_hummatech/presentation/auth/register/widgets/register_header.dart';
import 'package:pkl_hummatech/presentation/auth/register/widgets/register_form_fields.dart';
import 'package:pkl_hummatech/presentation/auth/register/widgets/register_footer.dart';

class RegisterPage extends GetView<RegisterController> {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: const Icon(
                    Icons.arrow_back_ios,
                    size: 20,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 20),
                const RegisterHeader(),
                const SizedBox(height: 40),
                RegisterFormFields(controller: controller),
                const SizedBox(height: 20),
                const RegisterFooter(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}