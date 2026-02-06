enum SubscriptionPlan {
  monthly,
  yearly,
}

extension SubscriptionPlanExtension on SubscriptionPlan {
  String get title {
    switch (this) {
      case SubscriptionPlan.monthly:
        return 'Месяц';
      case SubscriptionPlan.yearly:
        return 'Год';
    }
  }

  String get price {
    switch (this) {
      case SubscriptionPlan.monthly:
        return '299 ₽/мес';
      case SubscriptionPlan.yearly:
        return '1 790 ₽/год';
    }
  }

  String get discount {
    switch (this) {
      case SubscriptionPlan.monthly:
        return '';
      case SubscriptionPlan.yearly:
        return '−50%';
    }
  }
}
