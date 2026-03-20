import 'package:fadiplait/Features/Auth/Presentation/Widgets/verify_sign_view_screen.dart';
import 'package:fadiplait/Features/Auth/Presentation/sign_view_screen.dart';
import 'package:fadiplait/Features/Screens/Main/Presentation/main_view_screen.dart';
import 'package:fadiplait/Features/Start/Splash/splash_view_sreen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String main = '/main';
  static const String onBoarding = '/onBoarding';
  static const String selection = '/selection';
  static const String home = '/home';
  static const String login = '/login';
  static const String register = '/register';
  static const String verifySignView = '/verifySignView';
  static const String dashboard = '/dashboard';

  static final routes = [
    GetPage(
      name: splash,
      page: () => const SplashViewSreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 900),
    ),
    GetPage(
      name: login,
      // page: () => const MainScreensStructure(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 900),
      page: () => const SignViewScreen(),
    ),

    GetPage(
      name: verifySignView,
      page: () => const VerifySignViewScreen(),
      transition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: home,
      page: () => const MainViewScreen(),
      transition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 400),
    ),
    // GetPage(
    //   name: selection,
    //   page: () => const SelectionViewScreen(),
    //   transition: Transition.fadeIn,
    //   // transitionDuration: const Duration(milliseconds: 900),
    // ),
  ];
}
