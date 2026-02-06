import 'package:flutter/material.dart';
import '../../../core/services/subscription_service.dart';
import '../models/subscription_plan.dart';
import '../widgets/plan_card.dart';
import '../../home/screens/home_screen.dart';

class PaywallScreen extends StatefulWidget {
  final SubscriptionService subscriptionService;
  final VoidCallback onPurchased;
  final VoidCallback? onSubscriptionReset;

  const PaywallScreen({
    super.key,
    required this.subscriptionService,
    required this.onPurchased,
    this.onSubscriptionReset,
  });

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  SubscriptionPlan _selectedPlan = SubscriptionPlan.monthly;
  bool _isProcessing = false;

  static const _plans = [
    SubscriptionPlan.monthly,
    SubscriptionPlan.yearly,
  ];

  Future<void> _handlePurchase() async {
    if (_isProcessing) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      // Сохраняем подписку
      await widget.subscriptionService.purchaseSubscription();
      
      if (!mounted) return;
      
      // Сохраняем контекст и callback перед навигацией
      final navigatorContext = context;
      final onPurchasedCallback = widget.onPurchased;
      
      // Переходим на главный экран, заменяя весь стек навигации
      Navigator.of(navigatorContext).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => HomeScreen(
            subscriptionService: widget.subscriptionService,
            onSubscriptionReset: widget.onSubscriptionReset ?? () {},
            onPurchased: onPurchasedCallback,
          ),
        ),
        (_) => false,
      );
      
      // Обновляем состояние после навигации через следующий кадр
      WidgetsBinding.instance.addPostFrameCallback((_) {
        onPurchasedCallback();
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Ошибка при покупке: $e'),
            backgroundColor: Colors.red,
          ),
        );
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Выберите подписку'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Text(
                'Получите полный доступ',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Выберите план и продолжите',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 32),
              ..._plans.map(
                (plan) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: PlanCard(
                    plan: plan,
                    isSelected: _selectedPlan == plan,
                    onTap: () => setState(() => _selectedPlan = plan),
                  ),
                ),
              ),
              const Spacer(),
              FilledButton(
                onPressed: _isProcessing ? null : _handlePurchase,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isProcessing
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text('Продолжить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
