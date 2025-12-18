import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/core/services/project_service.dart';
import 'package:pkl_hummatech/presentation/auth/datadiri/controllers/datadiri_controller.dart';
import 'package:pkl_hummatech/presentation/auth/datadiri/pages/datadiri_page.dart';
import 'package:pkl_hummatech/presentation/auth/forgot_password/controllers/forgot_password_controller.dart';
import 'package:pkl_hummatech/presentation/auth/forgot_password/controllers/reset_password_controller.dart';
import 'package:pkl_hummatech/presentation/auth/forgot_password/controllers/verify_otp_controller.dart';
import 'package:pkl_hummatech/presentation/auth/forgot_password/pages/forgot_password_page.dart';
import 'package:pkl_hummatech/presentation/auth/forgot_password/pages/reset_password_page.dart';
import 'package:pkl_hummatech/presentation/auth/forgot_password/pages/verify_otp_page.dart';
import 'package:pkl_hummatech/presentation/auth/login/controllers/login_controller.dart';
import 'package:pkl_hummatech/presentation/auth/login/pages/login_page.dart';
import 'package:pkl_hummatech/presentation/auth/register/controllers/register_controller.dart';
import 'package:pkl_hummatech/presentation/auth/register/pages/register_page.dart';
import 'package:pkl_hummatech/presentation/global/jurnal/pages/detail_jurnal_page.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/bindings/pernyataan_diri_bindings.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/pages/pernyataandiri_pages.dart';
import 'package:pkl_hummatech/presentation/global/pernyataan_diri/pages/succes_pernyataandiri_pages.dart';
import 'package:pkl_hummatech/presentation/global/tambah_jurnal/controllers/tambah_jurnal_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bindings/absensi_bindings.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/controllers/absensi_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/pages/absensi_page.dart';
// ✅ IMPORT BUKTI ABSEN PAGE
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/pages/bukti_absen_page.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/bukti&detail_absen/pages/detail_izin_page.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/upload_izin_absen/bindings/upload_izin_bindings.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/upload_izin_absen/controllers/upload_izin_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/upload_izin_absen/controllers/information_field_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/absensi/upload_izin_absen/pages/upload_izin_page.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/bindings/dashboard_binding.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/controllers/dashboard_chart_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/controllers/dashboard_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/controllers/recent_projects_controller.dart';
import 'package:pkl_hummatech/presentation/mainapproved/dashboard/pages/dashboard_page.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/controllers/revisi_controller.dart';
import 'package:pkl_hummatech/presentation/global/detailproject/pages/revisi_page.dart';
import 'package:pkl_hummatech/presentation/global/filter/bindings/filter_binding.dart';
import 'package:pkl_hummatech/presentation/global/filter/pages/filter_page.dart';
import 'package:pkl_hummatech/presentation/global/jurnal/controllers/jurnal_controller.dart';
import 'package:pkl_hummatech/presentation/global/jurnal/pages/jurnal_page.dart';
import 'package:pkl_hummatech/presentation/global/notification/controllers/notification_controller.dart';
import 'package:pkl_hummatech/presentation/global/notification/pages/notification_page.dart';
import 'package:pkl_hummatech/presentation/mainapproved/piket/pages/piket_page.dart';
import 'package:pkl_hummatech/presentation/global/presentasi/controllers/presentasi_controllers.dart';
import 'package:pkl_hummatech/presentation/global/presentasi/page/presentasi_page.dart';
import 'package:pkl_hummatech/presentation/mainapproved/project/controllers/project_controllers.dart';
import 'package:pkl_hummatech/presentation/mainapproved/project/pages/project_pages.dart';
import 'package:pkl_hummatech/presentation/mainapproved/project/views/route_project_views.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/controllers/riwayat_presentasi_controllers.dart';
import 'package:pkl_hummatech/presentation/global/riwayat_presentasi/pages/riwayat_presentasi_page.dart';
import 'package:pkl_hummatech/presentation/global/search/controllers/search_controller.dart';
import 'package:pkl_hummatech/presentation/global/search/pages/search_page.dart';
import 'package:pkl_hummatech/presentation/global/tambah_jurnal/pages/tambah_jurnal_page.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/applied_jobs/controllers/applied_jobs_controller.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/applied_jobs/pages/applied_jobs_page.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/applied_jobs/pages/detail_lowongan_page.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/controllers/lowongan_controllers.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/lowongan/pages/lowongan_page.dart';
import 'package:pkl_hummatech/presentation/mainunapproved/home/pages/home_lowongan_page.dart';
import 'package:pkl_hummatech/presentation/main_controller.dart';
import 'package:pkl_hummatech/presentation/main_wrapper.dart';
import 'package:pkl_hummatech/presentation/global/profile/controllers/change_password_controller.dart';
import 'package:pkl_hummatech/presentation/global/profile/controllers/data_pribadi_controller.dart';
import 'package:pkl_hummatech/presentation/global/profile/controllers/detail_pribadi_controller.dart';
import 'package:pkl_hummatech/presentation/global/profile/controllers/notification_settings_controller.dart';
import 'package:pkl_hummatech/presentation/global/profile/controllers/profile_controller.dart';
import 'package:pkl_hummatech/presentation/global/profile/pages/change_password_page.dart';
import 'package:pkl_hummatech/presentation/global/profile/pages/data_pribadi_page.dart';
import 'package:pkl_hummatech/presentation/global/profile/pages/detail_pribadi_page.dart';
import 'package:pkl_hummatech/presentation/global/profile/pages/notification_settings_page.dart';
import 'package:pkl_hummatech/presentation/global/profile/pages/profile_page.dart';
import 'package:pkl_hummatech/presentation/main_wrapper_binding.dart';
import 'package:pkl_hummatech/presentation/onboarding/pages/login_or_register_page.dart';
import 'package:pkl_hummatech/presentation/onboarding/pages/welcome_page.dart';
import 'package:pkl_hummatech/presentation/splash/splash_screen.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static final routes = [
    // ==================== AUTH ROUTES ====================
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.ONBOARDING1,
      page: () => WelcomePage(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.ONBOARDING2,
      page: () => LoginOrRegisterPage(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LoginController>(() => LoginController());
      }),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => RegisterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RegisterController>(() => RegisterController());
      }),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.DATA_DIRI,
      page: () => DatadiriPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DatadiriController>(() => DatadiriController());
      }),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD,
      page: () => ForgotPasswordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ForgotPasswordController>(() => ForgotPasswordController());
      }),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.VERIFY_OTP,
      page: () => VerifyOtpPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<VerifyOtpController>(() => VerifyOtpController());
      }),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD,
      page: () => ResetPasswordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ResetPasswordController>(() => ResetPasswordController());
      }),
      transition: Transition.rightToLeft,
    ),

    // ==================== MAIN WRAPPER ROUTES ====================
    GetPage(
      name: _Paths.MAIN,
      page: () => const MainWrapperApproved(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MainWrapperController>(() => MainWrapperController());
      }),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.MAIN_UNAPPROVED,
      page: () => const MainWrapperUnapproved(),
      bindings: [
        MainWrapperBinding(),
        UnapprovedMainBinding(),
      ],
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const MainWrapperApproved(),
      binding: BindingsBuilder(() {
        Get.lazyPut<MainWrapperController>(() => MainWrapperController());
      }),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.MAIN_APPROVED,
      page: () => const MainWrapperApproved(),
      bindings: [
        MainWrapperBinding(),
        ApprovedMainBinding(),
        BindingsBuilder(() {
          Get.lazyPut<AbsensiController>(() => AbsensiController());
          Get.lazyPut<DashboardController>(() => DashboardController());
          Get.lazyPut<DashboardChartController>(() => DashboardChartController());
          Get.lazyPut<ProjectService>(() => ProjectService());
          Get.lazyPut<RecentProjectsController>(
            () => RecentProjectsController(Get.find<ProjectService>())
          );
        }),
      ],
      transition: Transition.fadeIn,
    ),

    // ==================== USER BELUM APPROVED ROUTES ====================
    GetPage(
      name: _Paths.HOME,
      page: () => HomeLowonganPage(),
    ),
    GetPage(
      name: _Paths.SEARCH,
      page: () => SearchPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SearchPageController>(() => SearchPageController());
      }),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.FILTER,
      page: () => const FilterPage(),
      binding: FilterBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.LOWONGAN,
      page: () => LowonganPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LowonganControllers>(() => LowonganControllers());
      }),
      transition: Transition.rightToLeft,
    ),
    
    GetPage(
      name: _Paths.DETAIL_LOWONGAN,
      page: () => const DetailLowonganPage(),
      binding: BindingsBuilder(() {
        // No specific controller, menggunakan arguments
      }),
      transition: Transition.rightToLeft,
    ),
    
    GetPage(
      name: _Paths.PERNYATAAN_DIRI,
      page: () => PernyataanDiriPage(),
      binding: PernyataanDiriBinding(),
      transition: Transition.rightToLeft,
    ),
    
    GetPage(
      name: _Paths.APPLY_SUCCESS,
      page: () => const JobApplicationSuccessPage(),
      transition: Transition.rightToLeft,
    ),
    
    GetPage(
      name: _Paths.APPLY_JOB,
      page: () => const DetailLowonganPage(),
      binding: BindingsBuilder(() {
        // No specific controller
      }),
      transition: Transition.rightToLeft,
    ),
    
    GetPage(
      name: _Paths.APPLIED_JOBS,
      page: () => AppliedJobsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AppliedJobsController>(() => AppliedJobsController());
      }),
    ),

    // ==================== USER SUDAH APPROVED ROUTES ====================
    GetPage(
      name: _Paths.DASHBOARD_HOME,
      page: () => const DashboardPage(),
      binding: DashboardBinding(),
    ),
    
    // ✅ ABSENSI ROUTES - FIXED
    GetPage(
      name: _Paths.ABSENSI,
      page: () => const AbsensiPage(),
      binding: AbsensiBinding(),
    ),
    
    // ✅ NEW: ROUTE BUKTI ABSEN
    GetPage(
      name: _Paths.BUKTI_ABSEN,
      page: () => const BuktiAbsenPage(),
      binding: BindingsBuilder(() {
        // Tidak perlu binding khusus, BuktiAbsenPage menggunakan controller lokal
      }),
      transition: Transition.rightToLeft,
    ),
    
    // ✅ NEW: ROUTE DETAIL IZIN
    GetPage(
      name: _Paths.DETAIL_IZIN,
      page: () => const DetailIzinPage(),
      binding: BindingsBuilder(() {
        // Tidak perlu binding khusus, DetailIzinPage menggunakan controller lokal
      }),
      transition: Transition.rightToLeft,
    ),
    
    // ✅ UPLOAD IZIN - DENGAN BINDING LENGKAP
    GetPage(
      name: _Paths.UPLOAD_IZIN_ABSEN,
      page: () => const UploadIzinPage(),
      binding: UploadIzinBinding(), // Menggunakan binding yang sudah ada
      transition: Transition.rightToLeft,
    ),
    
    // Piket Route
    GetPage(
      name: _Paths.PIKET,
      page: () => const PiketPage(),
      binding: BindingsBuilder(() {
        // No binding needed
      }),
    ),
    
    // Jurnal Routes
    GetPage(
      name: _Paths.JURNAL,
      page: () => const JurnalPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<JurnalController>(() => JurnalController());
      }),
    ),
    
    GetPage(
      name: _Paths.TAMBAH_JURNAL,
      page: () => const FormJurnalPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<FormJurnalController>(() => FormJurnalController());
      }),
      transition: Transition.rightToLeft,
    ),
    
    GetPage(
      name: _Paths.DETAIL_JURNAL,
      page: () => const DetailJurnalPage(),
      transition: Transition.rightToLeft,
    ),
    
    // Project Routes
    GetPage(
      name: _Paths.PROJECT,
      page: () => ProjekPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ProjekController>(() => ProjekController());
      }),
    ),
    GetPage(
      name: _Paths.ROUTE_PROJECT,
      page: () => RouteProjekView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ProjekController>(() => ProjekController());
      }),
      transition: Transition.rightToLeft,
    ),
    
    // ✅ FIXED: DETAIL PROJECT - MENUJU REVISI PAGE
    GetPage(
      name: _Paths.DETAIL_PROJECT,
      page: () => const RevisiProjectPage(), // ✅ Ganti dari Container() ke RevisiProjectPage()
      binding: BindingsBuilder(() {
        Get.lazyPut<RevisiController>(() => RevisiController());
      }),
      transition: Transition.rightToLeft,
    ),
    
    GetPage(
      name: _Paths.REVISI,
      page: () => const RevisiProjectPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RevisiController>(() => RevisiController());
      }),
      transition: Transition.rightToLeft,
    ),
    
    // ✅ PRESENTASI ROUTES - DENGAN BINDING LENGKAP
    GetPage(
      name: _Paths.PRESENTASI,
      page: () => PresentasiPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<PresentasiController>(() => PresentasiController());
      }),
    ),
    GetPage(
      name: _Paths.RIWAYAT_PRESENTASI,
      page: () => RiwayatPresentasiPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<RiwayatPresentasiController>(() => RiwayatPresentasiController());
      }),
      transition: Transition.rightToLeft,
    ),
    
    // Notification Route
    GetPage(
      name: _Paths.NOTIFICATION,
      page: () => NotificationPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NotificationController>(() => NotificationController());
      }),
      transition: Transition.rightToLeft,
    ),

    // ==================== PROFILE ROUTES (SHARED) ====================
    GetPage(
      name: _Paths.PROFILE,
      page: () => ProfilePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ProfileController>(() => ProfileController());
      }),
    ),
    GetPage(
      name: _Paths.DETAIL_PRIBADI,
      page: () => DetailPribadiPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DetailPribadiController>(() => DetailPribadiController());
      }),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.DATA_PRIBADI,
      page: () => DataPribadiPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DataPribadiController>(() => DataPribadiController());
      }),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.NOTIFICATION_SETTINGS,
      page: () => NotificationSettingsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<NotificationSettingsController>(() => NotificationSettingsController());
      }),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD,
      page: () => ChangePasswordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ChangePasswordController>(() => ChangePasswordController());
      }),
      transition: Transition.rightToLeft,
    ),
  ];
}