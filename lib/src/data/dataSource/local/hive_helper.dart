import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/utils/logger.dart';
import '../../../models/remote_response/user_model.dart';

class HiveHelper {
  HiveHelper._();
  
  // Box names
  static const String userBox = 'userBox';
  static const String cacheBox = 'cacheBox';
  static const String settingsBox = 'settingsBox';
  static const String postsBox = 'postsBox';
  static const String eventsBox = 'eventsBox';
  static const String notificationsBox = 'notificationsBox';
  
  // Initialize Hive
  static Future<void> init() async {
    try {
      await Hive.initFlutter();
      
      // Register adapters
      _registerAdapters();
      
      // Open boxes
      await _openBoxes();
      
      Logger.i('Hive initialized successfully', tag: 'HIVE');
    } catch (e) {
      Logger.e('Failed to initialize Hive', tag: 'HIVE', error: e);
      rethrow;
    }
  }
  
  // Register type adapters
  static void _registerAdapters() {
    // Register custom type adapters here
    // Example: Hive.registerAdapter(UserModelAdapter());
  }
  
  // Open all required boxes
  static Future<void> _openBoxes() async {
    await openBox(userBox);
    await openBox(cacheBox);
    await openBox(settingsBox);
    await openBox(postsBox);
    await openBox(eventsBox);
    await openBox(notificationsBox);
  }
  
  // Open a box
  static Future<Box<T>> openBox<T>(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<T>(boxName);
    }
    return await Hive.openBox<T>(boxName);
  }
  
  // Get a box
  static Box<T> getBox<T>(String boxName) {
    if (!Hive.isBoxOpen(boxName)) {
      throw Exception('Box $boxName is not open. Call openBox() first.');
    }
    return Hive.box<T>(boxName);
  }
  
  // Close a box
  static Future<void> closeBox(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      await Hive.box(boxName).close();
    }
  }
  
  // Clear a box
  static Future<void> clearBox(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      await Hive.box(boxName).clear();
    }
  }
  
  // Delete a box
  static Future<void> deleteBox(String boxName) async {
    await Hive.deleteBoxFromDisk(boxName);
  }
  
  // Clear all boxes
  static Future<void> clearAll() async {
    final boxes = [
      userBox,
      cacheBox,
      settingsBox,
      postsBox,
      eventsBox,
      notificationsBox,
    ];
    
    for (final boxName in boxes) {
      await clearBox(boxName);
    }
  }
  
  // Close all boxes
  static Future<void> closeAll() async {
    await Hive.close();
  }
  
  // Cache operations
  static Future<void> cacheData(String key, dynamic data, {Duration? expiry}) async {
    final box = getBox(cacheBox);
    final cacheEntry = {
      'data': data,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'expiry': expiry?.inMilliseconds,
    };
    await box.put(key, cacheEntry);
  }
  
  static dynamic getCachedData(String key) {
    final box = getBox(cacheBox);
    final cacheEntry = box.get(key);
    
    if (cacheEntry == null) return null;
    
    final timestamp = cacheEntry['timestamp'] as int?;
    final expiry = cacheEntry['expiry'] as int?;
    
    if (timestamp != null && expiry != null) {
      final now = DateTime.now().millisecondsSinceEpoch;
      if (now - timestamp > expiry) {
        box.delete(key);
        return null;
      }
    }
    
    return cacheEntry['data'];
  }
  
  static Future<void> removeCachedData(String key) async {
    final box = getBox(cacheBox);
    await box.delete(key);
  }
  
  // User operations
  static Future<void> saveUser(UserModel user) async {
    final box = getBox(userBox);
    await box.put('currentUser', user.toJson());
  }
  
  static UserModel? getUser() {
    final box = getBox(userBox);
    final userData = box.get('currentUser');
    if (userData != null) {
      return UserModel.fromJson(Map<String, dynamic>.from(userData));
    }
    return null;
  }
  
  static Future<void> removeUser() async {
    final box = getBox(userBox);
    await box.delete('currentUser');
  }
  
  // Settings operations
  static Future<void> saveSetting(String key, dynamic value) async {
    final box = getBox(settingsBox);
    await box.put(key, value);
  }
  
  static T? getSetting<T>(String key, {T? defaultValue}) {
    final box = getBox(settingsBox);
    return box.get(key, defaultValue: defaultValue) as T?;
  }
  
  static Future<void> removeSetting(String key) async {
    final box = getBox(settingsBox);
    await box.delete(key);
  }
  
  // List operations
  static Future<void> saveList(String boxName, String key, List<dynamic> list) async {
    final box = getBox(boxName);
    await box.put(key, list);
  }
  
  static List<T> getList<T>(String boxName, String key, {List<T>? defaultValue}) {
    final box = getBox(boxName);
    final list = box.get(key, defaultValue: defaultValue);
    if (list is List) {
      return list.cast<T>();
    }
    return defaultValue ?? [];
  }
  
  static Future<void> addToList(String boxName, String key, dynamic item) async {
    final list = getList(boxName, key);
    list.add(item);
    await saveList(boxName, key, list);
  }
  
  static Future<void> removeFromList(String boxName, String key, dynamic item) async {
    final list = getList(boxName, key);
    list.remove(item);
    await saveList(boxName, key, list);
  }
}