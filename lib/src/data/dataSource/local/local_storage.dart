import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../core/constants/app_config.dart';
import '../../../core/utils/logger.dart';

class LocalStorage extends GetxService {
  late GetStorage _storage;
  
  @override
  void onInit() {
    super.onInit();
    _storage = GetStorage();
    Logger.i('LocalStorage initialized', tag: 'STORAGE');
  }
  
  // Generic methods
  Future<void> write(String key, dynamic value) async {
    await _storage.write(key, value);
  }
  
  T? read<T>(String key) {
    return _storage.read<T>(key);
  }
  
  Future<void> remove(String key) async {
    await _storage.remove(key);
  }
  
  Future<void> clearAll() async {
    await _storage.erase();
  }
  
  bool hasData(String key) {
    return _storage.hasData(key);
  }
  
  // Auth token methods
  Future<void> saveAuthToken(String token) async {
    await write(AppConfig.authTokenKey, token);
  }
  
  String? getAuthToken() {
    return read<String>(AppConfig.authTokenKey);
  }
  
  Future<void> removeAuthToken() async {
    await remove(AppConfig.authTokenKey);
  }
  
  // Refresh token methods
  Future<void> saveRefreshToken(String token) async {
    await write(AppConfig.refreshTokenKey, token);
  }
  
  String? getRefreshToken() {
    return read<String>(AppConfig.refreshTokenKey);
  }
  
  Future<void> removeRefreshToken() async {
    await remove(AppConfig.refreshTokenKey);
  }
  
  // User data methods
  Future<void> saveUserData(Map<String, dynamic> userData) async {
    await write(AppConfig.userDataKey, userData);
  }
  
  Map<String, dynamic>? getUserData() {
    final data = read(AppConfig.userDataKey);
    if (data != null && data is Map) {
      return Map<String, dynamic>.from(data);
    }
    return null;
  }
  
  Future<void> removeUserData() async {
    await remove(AppConfig.userDataKey);
  }
  
  // Theme methods
  Future<void> saveThemeMode(String theme) async {
    await write(AppConfig.themeKey, theme);
  }
  
  String? getThemeMode() {
    return read<String>(AppConfig.themeKey);
  }
  
  // Language methods
  Future<void> saveLanguage(String language) async {
    await write(AppConfig.languageKey, language);
  }
  
  String? getLanguage() {
    return read<String>(AppConfig.languageKey);
  }
  
  // Onboarding methods
  Future<void> setOnboardingCompleted(bool completed) async {
    await write(AppConfig.onboardingKey, completed);
  }
  
  bool isOnboardingCompleted() {
    return read<bool>(AppConfig.onboardingKey) ?? false;
  }
  
  // Clear auth data
  Future<void> clearAuthData() async {
    await removeAuthToken();
    await removeRefreshToken();
    await removeUserData();
  }
  
  // Save object as JSON
  Future<void> saveObject(String key, Map<String, dynamic> object) async {
    await write(key, object);
  }
  
  // Get object from JSON
  Map<String, dynamic>? getObject(String key) {
    final data = read(key);
    if (data != null && data is Map) {
      return Map<String, dynamic>.from(data);
    }
    return null;
  }
  
  // Save list
  Future<void> saveList(String key, List<dynamic> list) async {
    await write(key, list);
  }
  
  // Get list
  List<T>? getList<T>(String key) {
    final data = read(key);
    if (data != null && data is List) {
      return data.cast<T>();
    }
    return null;
  }
  
  // Cache with expiry
  Future<void> cacheWithExpiry(String key, dynamic value, Duration expiry) async {
    final expiryTime = DateTime.now().add(expiry).millisecondsSinceEpoch;
    await write(key, {
      'value': value,
      'expiry': expiryTime,
    });
  }
  
  T? getCachedValue<T>(String key) {
    final cached = read(key);
    if (cached != null && cached is Map) {
      final expiry = cached['expiry'] as int?;
      if (expiry != null && DateTime.now().millisecondsSinceEpoch > expiry) {
        remove(key);
        return null;
      }
      return cached['value'] as T?;
    }
    return null;
  }
  
  // Listeners
  VoidCallback listen(String key, VoidCallback callback) {
    return _storage.listen(() {
      callback();
    });
  }
  
  VoidCallback listenKey(String key, Function callback) {
    return _storage.listenKey(key, callback);
  }
  
  void removeListener(VoidCallback listener) {
    _storage.removeListen(listener);
  }
}