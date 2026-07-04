import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Currency {
  final String code;
  final String symbol;
  final String name;

  const Currency({
    required this.code,
    required this.symbol,
    required this.name,
  });
}

class CurrencyProvider extends ChangeNotifier {
  static const List<Currency> availableCurrencies = [
    Currency(code: 'BHD', symbol: 'BD', name: 'Bahrain'),
    Currency(code: 'SAR', symbol: 'SR', name: 'Saudi'),
    Currency(code: 'USD', symbol: '\$', name: 'USD'),
    Currency(code: 'EUR', symbol: '\u20AC', name: 'Euro'),
  ];

  Currency _selectedCurrency = availableCurrencies[0];

  Currency get selectedCurrency => _selectedCurrency;
  String get symbol => _selectedCurrency.symbol;

  final SupabaseClient _supabase = Supabase.instance.client;

  Currency? get _localFallback {
    for (final c in availableCurrencies) {
      if (c.code == 'BHD') return c;
    }
    return availableCurrencies[0];
  }

  Future<void> loadCurrency() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      final response = await _supabase
          .from('profiles')
          .select('currency')
          .eq('id', userId)
          .single();

      final code = response['currency'] as String? ?? 'BHD';
      _selectedCurrency = availableCurrencies.firstWhere(
        (c) => c.code == code,
        orElse: () => availableCurrencies[0],
      );
      notifyListeners();
    } catch (e) {
      _selectedCurrency = _localFallback ?? availableCurrencies[0];
      notifyListeners();
    }
  }

  Future<void> setCurrency(Currency currency) async {
    _selectedCurrency = currency;
    notifyListeners();

    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      await _supabase
          .from('profiles')
          .update({'currency': currency.code})
          .eq('id', userId);
    } catch (e) {
      //
    }
  }
}
