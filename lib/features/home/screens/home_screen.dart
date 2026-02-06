import 'package:flutter/material.dart';
import '../../../core/services/subscription_service.dart';
import '../../../app.dart';
import 'content_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final SubscriptionService subscriptionService;
  final VoidCallback onSubscriptionReset;
  final VoidCallback? onPurchased;

  const HomeScreen({
    super.key,
    required this.subscriptionService,
    required this.onSubscriptionReset,
    this.onPurchased,
  });

  Future<void> _handleResetSubscription(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Сбросить подписку?'),
        content: const Text(
          'Это действие сбросит вашу подписку. Вы сможете пройти онбординг заново.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Сбросить'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      // Сбрасываем подписку
      await subscriptionService.resetSubscription();
      
      // Возвращаемся к AppRouter, который автоматически покажет OnboardingFlow,
      // так как подписка сброшена. Создаём новый AppRouter, чтобы избежать проблем с dispose
      if (context.mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => AppRouter(
              subscriptionService: subscriptionService,
            ),
          ),
          (_) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final contentItems = [
      (
        title: 'Элемент контента 1',
        subtitle: 'Описание элемента 1',
        icon: Icons.article_outlined,
      ),
      (
        title: 'Элемент контента 2',
        subtitle: 'Подкаст о продуктивности',
        icon: Icons.podcasts,
      ),
      (
        title: 'Элемент контента 3',
        subtitle: 'Видео-урок по приложению',
        icon: Icons.play_circle_fill,
      ),
      (
        title: 'Элемент контента 4',
        subtitle: 'Подборка полезных советов',
        icon: Icons.lightbulb_outline,
      ),
      (
        title: 'Элемент контента 5',
        subtitle: 'Избранная коллекция',
        icon: Icons.star_border_rounded,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Главная'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Сбросить подписку',
            onPressed: () => _handleResetSubscription(context),
          ),
        ],
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: const Border(
          bottom: BorderSide(
            color: Colors.grey,
            width: 0.5,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 32,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Подписка активна',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Вы получили полный доступ ко всем функциям приложения.',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Рекомендуемое',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            ...contentItems.map(
              (item) => ListTile(
                leading: CircleAvatar(
                  child: Icon(item.icon),
                ),
                title: Text(item.title),
                subtitle: Text(item.subtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  final description =
                      'Подробное описание: ${item.title}. Здесь может быть текст статьи, '
                      'краткое введение или любая другая информация, которую вы хотите показать '
                      'пользователю после нажатия.';

                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => ContentDetailScreen(
                      title: item.title,
                      description: description,
                      icon: item.icon,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
