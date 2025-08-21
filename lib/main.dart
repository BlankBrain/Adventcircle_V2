import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'src/core/app_export.dart';
import 'src/localization/app_localization.dart';
import 'src/routes/app_pages.dart';
import 'src/theme/controller/theme_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize storage
  await GetStorage.init();
  await Hive.initFlutter();
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Initialize theme controller
  Get.put(ThemeController());
  
  runApp(const AdventCircleApp());
}

class AdventCircleApp extends StatelessWidget {
  const AdventCircleApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    
    return GetMaterialApp(
      title: 'AdventCircle',
      debugShowCheckedModeBanner: false,
      
      // Theme configuration
      theme: themeController.lightTheme,
      darkTheme: themeController.darkTheme,
      themeMode: themeController.themeMode,
      
      // Localization
      translations: AppLocalization(),
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      
      // Routing
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      
      // Global configurations
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
      
      // Error handling
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
          child: child!,
        );
      },
    );
  }
}