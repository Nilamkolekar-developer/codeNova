import 'package:codenova/logic/bindings/contact_bindings.dart';
import 'package:codenova/logic/bindings/home_bindings.dart';
import 'package:codenova/logic/bindings/services_bindings.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/views/screens/about/about_screen.dart';
import 'package:codenova/views/screens/contact/contact_screen.dart';
import 'package:codenova/views/screens/home/home_screen.dart';
import 'package:codenova/views/screens/services/services_screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const Duration _duration = Duration(milliseconds: 350);

  static final List<GetPage<dynamic>> routes = [
    GetPage(
      name: Routes.homeScreen,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
      transitionDuration: _duration,
    ),
    GetPage(
      name: Routes.servicesScreen,
      page: () => const ServicesScreen(),
      binding: ServicesBinding(),
      transition: Transition.fadeIn,
      transitionDuration: _duration,
    ),
    GetPage(
      name: Routes.aboutScreen,
      page: () => const AboutScreen(),
      transition: Transition.fadeIn,
      transitionDuration: _duration,
    ),
    GetPage(
      name: Routes.contactScreen,
      page: () => const ContactScreen(),
      binding: ContactBinding(),
      transition: Transition.fadeIn,
      transitionDuration: _duration,
    ),
  ];
}
