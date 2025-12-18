import 'package:get/get.dart';
import 'package:pkl_hummatech/core/routes/app_pages.dart';

class LoginOrRegisterController extends GetxController {
  void navigateToLogin() => Get.toNamed(AppRoutes.LOGIN);
  void navigateToRegister() => Get.toNamed(AppRoutes.REGISTER);
  void goBack() => Get.back();
}