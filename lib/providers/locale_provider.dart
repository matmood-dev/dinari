import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  bool get isArabic => _locale.languageCode == 'ar';

  final SupabaseClient _supabase = Supabase.instance.client;

  Future<void> loadLocale() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      final response = await _supabase
          .from('profiles')
          .select('language')
          .eq('id', userId)
          .single();

      final lang = response['language'] as String? ?? 'en';
      _locale = Locale(lang);
      notifyListeners();
    } catch (e) {
      _locale = const Locale('en');
      notifyListeners();
    }
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    notifyListeners();

    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      await _supabase
          .from('profiles')
          .update({'language': locale.languageCode})
          .eq('id', userId);
    } catch (e) {
      //
    }
  }
}
