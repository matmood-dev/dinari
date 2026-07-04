import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import '../main.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _showRegister = false;
  bool _wasAuthenticated = false;

  @override
  Widget build(BuildContext context) {
    final authService = context.watch<AuthService>();

    if (authService.isAuthenticated) {
      _wasAuthenticated = true;
      return const HomeScreen();
    }

    if (_wasAuthenticated) {
      _wasAuthenticated = false;
      _showRegister = false;
    }

    if (_showRegister) {
      return RegisterScreen(
        onToggleToLogin: () {
          setState(() {
            _showRegister = false;
          });
        },
      );
    }

    return LoginScreen(
      onToggleToRegister: () {
        setState(() {
          _showRegister = true;
        });
      },
    );
  }
}
