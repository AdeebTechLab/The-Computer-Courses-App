import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String _settingsBox = 'settings';
  static const String _userBox = 'user';
  static const String _cacheBox = 'cache';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(_settingsBox);
    await Hive.openBox(_userBox);
    await Hive.openBox(_cacheBox);
  }

  // Generic helpers
  static Box get _settings => Hive.box(_settingsBox);
  static Box get _user => Hive.box(_userBox);
  static Box get _cache => Hive.box(_cacheBox);

  // Settings
  static dynamic getSetting(String key, {dynamic defaultValue}) =>
      _settings.get(key, defaultValue: defaultValue);

  static Future<void> setSetting(String key, dynamic value) =>
      _settings.put(key, value);

  static Future<void> removeSetting(String key) => _settings.delete(key);

  // Onboarding
  static bool get isOnboardingComplete =>
      getSetting('onboarding_complete', defaultValue: false) == true;

  static Future<void> completeOnboarding() =>
      setSetting('onboarding_complete', true);

  // User data
  static dynamic getUser(String key, {dynamic defaultValue}) =>
      _user.get(key, defaultValue: defaultValue);

  static Future<void> setUser(String key, dynamic value) =>
      _user.put(key, value);

  static Future<void> clearUser() => _user.clear();

  // Cache
  static dynamic getCache(String key, {dynamic defaultValue}) =>
      _cache.get(key, defaultValue: defaultValue);

  static Future<void> setCache(String key, dynamic value) =>
      _cache.put(key, value);

  static Future<void> removeCache(String key) => _cache.delete(key);

  static Future<void> clearCache() => _cache.clear();

  // Wipe everything
  static Future<void> clearAll() async {
    await _settings.clear();
    await _user.clear();
    await _cache.clear();
  }
}
