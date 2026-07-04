import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  final SupabaseClient _supabase = Supabase.instance.client;

  Future<void> loadTheme() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      final response = await _supabase
          .from('profiles')
          .select('theme_mode')
          .eq('id', userId)
          .single();

      final mode = response['theme_mode'] as String? ?? 'dark';
      _themeMode = mode == 'light' ? ThemeMode.light : ThemeMode.dark;
      notifyListeners();
    } catch (e) {
      _themeMode = ThemeMode.dark;
      notifyListeners();
    }
  }

  Future<void> toggleTheme() async {
    _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
    await _saveToSupabase();
  }

  Future<void> setDarkMode() async {
    _themeMode = ThemeMode.dark;
    notifyListeners();
    await _saveToSupabase();
  }

  Future<void> setLightMode() async {
    _themeMode = ThemeMode.light;
    notifyListeners();
    await _saveToSupabase();
  }

  Future<void> _saveToSupabase() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return;

      await _supabase
          .from('profiles')
          .update({'theme_mode': isDark ? 'dark' : 'light'})
          .eq('id', userId);
    } catch (e) {
      // Keep local state even if remote fails
    }
  }
}
