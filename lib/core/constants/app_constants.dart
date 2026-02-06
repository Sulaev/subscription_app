/// Константы приложения (размеры, значения)
class AppConstants {
  AppConstants._();

  // Размеры отступов
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  // Размеры иконок
  static const double iconSizeSmall = 14.0;
  static const double iconSizeMedium = 32.0;
  static const double iconSizeLarge = 80.0;
  static const double iconSizeExtraLarge = 120.0;

  // Размеры радиусов
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusExtraLarge = 20.0;

  // Анимации
  static const Duration animationDurationShort = Duration(milliseconds: 200);
  static const Duration animationDurationMedium = Duration(milliseconds: 300);
  static const Duration delayShort = Duration(milliseconds: 100);

  // Модальное окно
  static const double modalInitialSize = 0.75;
  static const double modalMinSize = 0.5;
  static const double modalMaxSize = 0.95;

  // Количество элементов контента
  static const int contentItemsCount = 5;

  // Сохранение подписки
  static const String subscriptionKey = 'has_subscription';
}
