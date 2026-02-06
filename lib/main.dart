import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';
import 'core/services/subscription_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final subscriptionService = SubscriptionService(prefs);
  runApp(SubscriptionApp(subscriptionService: subscriptionService));
}
