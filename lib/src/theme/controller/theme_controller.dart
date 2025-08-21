import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../core/constants/app_config.dart';
import '../theme_data/light_theme.dart';
import '../theme_data/dark_theme.dart';

class ThemeController extends GetxController {
  final GetStorage _storage = GetStorage();
  final _isDarkMode = false.obs;
  
  bool get isDarkMode => _isDarkMode.value;
  
  ThemeMode get themeMode => _isDarkMode.value ? ThemeMode.dark : ThemeMode.light;
  
  ThemeData get lightTheme => LightTheme.theme;
  ThemeData get darkTheme => DarkTheme.theme;
  
  @override
  void onInit() {
    super.onInit();
    _loadThemeFromStorage();
    ever(_isDarkMode, (_) => _saveThemeToStorage());
  }
  
  void toggleTheme() {
    _isDarkMode.value = !_isDarkMode.value;
    Get.changeThemeMode(themeMode);
  }
  
  void setThemeMode(ThemeMode mode) {
    _isDarkMode.value = mode == ThemeMode.dark;
    Get.changeThemeMode(mode);
  }
  
  void setDarkMode(bool value) {
    _isDarkMode.value = value;
    Get.changeThemeMode(themeMode);
  }
  
  void _loadThemeFromStorage() {
    final savedTheme = _storage.read(AppConfig.themeKey);
    if (savedTheme != null) {
      _isDarkMode.value = savedTheme == 'dark';
    } else {
      // Check system theme
      final brightness = WidgetsBinding.instance.platformDispatcher.platformBrightness;
      _isDarkMode.value = brightness == Brightness.dark;
    }
  }
  
  void _saveThemeToStorage() {
    _storage.write(AppConfig.themeKey, _isDarkMode.value ? 'dark' : 'light');
  }
  
  // Helper methods for theme-aware colors
  Color get primaryColor => Get.theme.primaryColor;
  Color get backgroundColor => Get.theme.scaffoldBackgroundColor;
  Color get surfaceColor => Get.theme.cardColor;
  Color get textColor => Get.theme.textTheme.bodyLarge?.color ?? Colors.black;
  Color get secondaryTextColor => Get.theme.textTheme.bodyMedium?.color ?? Colors.grey;
  
  // Helper method to get theme-aware asset
  String getThemedAsset(String lightAsset, String darkAsset) {
    return _isDarkMode.value ? darkAsset : lightAsset;
  }
}