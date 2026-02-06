import 'package:flutter/material.dart';
import 'core/services/subscription_service.dart';
import 'features/onboarding/screens/onboarding_flow.dart';
import 'features/paywall/screens/paywall_screen.dart';
import 'features/home/screens/home_screen.dart';

class SubscriptionApp extends StatelessWidget {
  final SubscriptionService subscriptionService;

  const SubscriptionApp({
    super.key,
    required this.subscriptionService,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Subscription App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: AppRouter(subscriptionService: subscriptionService),
    );
  }
}

class AppRouter extends StatefulWidget {
  final SubscriptionService subscriptionService;

  const AppRouter({
    super.key,
    required this.subscriptionService,
  });

  @override
  State<AppRouter> createState() => _AppRouterState();
}

class _AppRouterState extends State<AppRouter> {
  bool _isLoading = true;
  bool _isSubscribed = false;

  @override
  void initState() {
    super.initState();
    _checkSubscription();
  }

  Future<void> _checkSubscription() async {
    final subscribed = await widget.subscriptionService.isSubscribed();
    if (mounted) {
      setState(() {
        _isSubscribed = subscribed;
        _isLoading = false;
      });
    }
  }

  void _onPurchased() {
    if (mounted) {
      setState(() => _isSubscribed = true);
    }
  }

  void _onSubscriptionReset() {
    if (mounted) {
      setState(() => _isSubscribed = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_isSubscribed) {
      return HomeScreen(
        subscriptionService: widget.subscriptionService,
        onSubscriptionReset: _onSubscriptionReset,
        onPurchased: _onPurchased,
      );
    }

    return OnboardingFlow(
      onComplete: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => PaywallScreen(
            subscriptionService: widget.subscriptionService,
            onPurchased: _onPurchased,
            onSubscriptionReset: _onSubscriptionReset,
          ),
        ),
      ),
    );
  }
}
