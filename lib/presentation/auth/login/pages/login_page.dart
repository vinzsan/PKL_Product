import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/auth/login/controllers/login_controller.dart';
import 'package:pkl_hummatech/presentation/auth/login/widgets/login_header.dart';
import 'package:pkl_hummatech/presentation/auth/login/widgets/login_form_fields.dart';
import 'package:pkl_hummatech/presentation/auth/login/widgets/login_footer.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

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
                const SizedBox(height: 30),
                const LoginHeader(),
                const SizedBox(height: 40),
                LoginFormFields(controller: controller),
                const SizedBox(height: 24),
                const LoginFooter(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}