import 'package:codenova/logic/bindings/app_bindings.dart';
import 'package:codenova/routes/routes.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_theme.dart';
import 'package:codenova/utils/app_logs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class App {
  static final App instance = App();

  final String appName = 'CodeNova';

  bool _devMode = false;
  bool _appLog = false;

  bool get devMode => _devMode;
  bool get appLog => _appLog;

  void initAndRunApp({required bool devMode, required bool appLog}) {
    WidgetsFlutterBinding.ensureInitialized();
    _devMode = devMode;
    _appLog = appLog;
    appLogs('$appName started, devMode: $_devMode');
    runApp(const MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: App.instance.appName,
      theme: appTheme,
      initialBinding: AppBinding(),
      initialRoute: Routes.homeScreen,
      getPages: AppRoutes.routes,
      unknownRoute: AppRoutes.routes.first,
    );
  }
}
