import 'package:get/get.dart';

import '../modules/ General_controller/bindings/general_controller_bindings.dart';
import '../modules/account_setting_page/bindings/account_setting_page_binding.dart';
import '../modules/account_setting_page/views/account_setting_page_view.dart';
import '../modules/auth_pages/change_password/change_password.dart';
import '../modules/auth_pages/login_Sinup_page/bindings/login_sinup_page_binding.dart';
import '../modules/auth_pages/login_Sinup_page/views/login_page_view.dart';
import '../modules/auth_pages/login_Sinup_page/views/sin_up_view.dart';
import '../modules/auth_pages/otp_page/bindings/otp_page_binding.dart';
import '../modules/auth_pages/otp_page/views/otp_page_view.dart';
import '../modules/auth_pages/otp_page/views/second_otp_page_view.dart';
import '../modules/auth_pages/verify_page/bindings/verify_page_binding.dart';
import '../modules/auth_pages/verify_page/views/password_reset_page_view.dart';
import '../modules/auth_pages/verify_page/views/second_verify_page_view.dart';
import '../modules/auth_pages/verify_page/views/verify_page_view.dart';
import '../modules/change_password_page/bindings/change_password_page_binding.dart';
import '../modules/change_password_page/views/change_password_page_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/main_home_view.dart';
import '../modules/policy_terms_help_pages/bindings/policy_terms_help_pages_binding.dart';
import '../modules/policy_terms_help_pages/views/help_page.dart';
import '../modules/policy_terms_help_pages/views/policy_terms_help_pages_view.dart';
import '../modules/policy_terms_help_pages/views/privacy_policy.dart';
import '../modules/profile_page/bindings/profile_page_binding.dart';
import '../modules/profile_page/views/edit_profile.dart';
import '../modules/profile_page/views/main_profile_page_view.dart';
import '../modules/profile_page/views/profile_page_view.dart';
import '../modules/splash_page/bindings/splash_page_binding.dart';
import '../modules/splash_page/views/splash_page_view.dart';
import '../modules/task_details_page/bindings/task_details_page_binding.dart';
import '../modules/task_details_page/views/add_task_view.dart';
import '../modules/task_details_page/views/edit_task_view.dart';
import '../modules/task_details_page/views/task_details_page_view.dart';
import '../modules/welcome_page/bindings/welcome_page_binding.dart';
import '../modules/welcome_page/views/welcome_page_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static final INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => MainHomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.WELCOME_PAGE,
      page: () => WelcomePageView(),
      binding: WelcomePageBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_PAGE,
      page: () => const SplashPageView(),
      binding: SplashPageBinding(),
    ),
    GetPage(
      name: _Paths.TASK_DETAILS_PAGE,
      page: () => TaskDetailsPageView(),
      binding: TaskDetailsPageBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN_PAGE,
      page: () => LoginPageView(),
      binding: LoginSinupPageBinding(),
    ),
    GetPage(
      name: _Paths.SINUP_PAGE,
      page: () => SinUpView(),
      binding: LoginSinupPageBinding(),
    ),
    GetPage(
      name: _Paths.OTP_PAGE,
      page: () => const OtpPageView(),
      binding: OtpPageBinding(),
    ),
    GetPage(
      name: _Paths.SECOND_OTP_PAGE,
      page: () => const SecondOtpPageView(),
      binding: OtpPageBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_PAGE,
      page: () => VerifyPageView(),
      binding: VerifyPageBinding(),
    ),
    GetPage(
      name: _Paths.SECOND_VERIFY_PAGE,
      page: () => SecondVerifyPageView(),
      binding: VerifyPageBinding(),
    ),
    GetPage(
      name: _Paths.PASS_RES_PAGE,
      page: () => PsswordResetPageView(),
      binding: VerifyPageBinding(),
    ),
    GetPage(
      name: _Paths.ADD_TASK_VIEW,
      page: () => AddTaskView(),
      binding: TaskDetailsPageBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_TASK_VIEW,
      page: () => EditTaskView(),
      binding: TaskDetailsPageBinding(),
    ),

    // GetPage(
    //   name: Routes.HOME,
    //   page: () => HomeView(),
    //   binding: GeneralControllerBindings(),
    // ),
    GetPage(
      name: _Paths.MAIN_PROFILE_PAGE,
      page: () => MainProfilePageView(),
      binding: ProfilePageBinding(),
    ),
    GetPage(
      name: _Paths.PRO_File_PAGE,
      page: () => ProfilePageView(),
      binding: ProfilePageBinding(),
    ),
    GetPage(
      name: _Paths.ACCOUNT_SETTING_PAGE,
      page: () => const AccountSettingPageView(),
      binding: AccountSettingPageBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD_PAGE,
      page: () => ChangePasswordPageView(),
      binding: VerifyPageBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_PROFILE_PAGE,
      page: () => EditProfile(),
      binding: ProfilePageBinding(),
    ),
    GetPage(
      name: _Paths.POLICY_TERMS_HELP_PAGES,
      page: () => const PolicyTermsHelpPagesView(),
      binding: PolicyTermsHelpPagesBinding(),
    ),   GetPage(
      name: _Paths.POLICY_PAGES,
      page: () => const PrivacyPolicy(),
      binding: PolicyTermsHelpPagesBinding(),
    ),   GetPage(
      name: _Paths.HELP_PAGES,
      page: () => HelpPage(),
      binding: PolicyTermsHelpPagesBinding(),
    ),
  ];
}
