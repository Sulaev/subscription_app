import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

/// Сервис для хранения состояния подписки (SharedPreferences)
class SubscriptionService {
  final SharedPreferences _prefs;

  SubscriptionService(this._prefs);

  /// Проверяет, купил ли пользователь подписку
  Future<bool> isSubscribed() async {
    return _prefs.getBool(AppConstants.subscriptionKey) ?? false;
  }

  /// Эмулирует покупку подписки
  Future<void> purchaseSubscription() async {
    await _prefs.setBool(AppConstants.subscriptionKey, true);
  }

  /// Сброс подписки (для тестирования)
  Future<void> resetSubscription() async {
    await _prefs.remove(AppConstants.subscriptionKey);
  }
}
