import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'theme/app_theme.dart';
import 'theme/theme_provider.dart';
import 'services/auth_service.dart';
import 'providers/transaction_provider.dart';
import 'providers/currency_provider.dart';
import 'providers/locale_provider.dart';
import 'l10n/app_localizations.dart';
import 'screens/dashboard_screen.dart';
import 'screens/transactions_screen.dart';
import 'screens/analytics_screen.dart';
import 'screens/add_transaction_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/auth_wrapper.dart';
import 'widgets/floating_nav_bar.dart';
import 'widgets/responsive_layout.dart';
import 'widgets/web_sidebar.dart';
import 'widgets/web_top_bar.dart';

const String supabaseUrl = 'https://bbgowivpxgihctyiytpm.supabase.co';
const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJiZ293aXZweGdpaGN0eWl5dHBtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODMxNjUxMjgsImV4cCI6MjA5ODc0MTEyOH0.ilBf-BVkzCqcz8VQwVshedc63tyUB7lp_1NeyHEhYM8';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: supabaseUrl,
    publishableKey: supabaseAnonKey,
  );

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const DinariApp());
}

class DinariApp extends StatelessWidget {
  const DinariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
        ChangeNotifierProvider(create: (_) => CurrencyProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
      ],
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, themeProvider, localeProvider, _) {
          SystemChrome.setSystemUIOverlayStyle(
            SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: themeProvider.isDark
                  ? Brightness.light
                  : Brightness.dark,
            ),
          );
          return MaterialApp(
            title: 'Dinari',
            debugShowCheckedModeBanner: false,
            theme: lightTheme(),
            darkTheme: darkTheme(),
            themeMode: themeProvider.themeMode,
            locale: localeProvider.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const AuthWrapper(),
          );
        },
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  late final List<Widget> _screens = [
    const DashboardScreen(),
    const TransactionsScreen(),
    const AnalyticsScreen(),
    const SettingsScreen(),
  ];

  final List<String> _screenTitles = ['Dashboard', 'Transactions', 'Analytics', 'Settings'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionProvider>().loadTransactions();
      context.read<CurrencyProvider>().loadCurrency();
      context.read<LocaleProvider>().loadLocale();
    });
  }

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _showAddTransaction() {
    if (ResponsiveLayout.isMobile(context)) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => const AddTransactionScreen(),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500, maxHeight: 700),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: const AddTransactionScreen(),
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ResponsiveLayout(
      mobile: _buildMobileLayout(context),
      tablet: _buildWebLayout(context, l10n, isCollapsed: true),
      desktop: _buildWebLayout(context, l10n, isCollapsed: false),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewPadding.bottom;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          _screens[_currentIndex],
          Positioned(
            bottom: bottomPadding + 8,
            left: 0,
            right: 0,
            child: FloatingNavBar(
              currentIndex: _currentIndex,
              onTap: _onTap,
            ),
          ),
          Positioned(
            bottom: bottomPadding + 13,
            right: 28,
            child: _buildMobileAddButton(isDark),
          ),
        ],
      ),
    );
  }

  Widget _buildWebLayout(BuildContext context, AppLocalizations l10n, {required bool isCollapsed}) {
    return Scaffold(
      backgroundColor: AppTheme.background(context),
      body: Row(
        children: [
          WebSidebar(
            currentIndex: _currentIndex,
            onTap: _onTap,
            onAddTransaction: _showAddTransaction,
            isCollapsed: isCollapsed,
          ),
          Expanded(
            child: Column(
              children: [
                WebTopBar(
                  title: _screenTitles[_currentIndex],
                  onNotificationsTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                    );
                  },
                ),
                Expanded(
                  child: _screens[_currentIndex],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileAddButton(bool isDark) {
    return GestureDetector(
      onTap: _showAddTransaction,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xCC1A1A1A)
              : const Color(0xCCFFFFFF),
          shape: BoxShape.circle,
          border: Border.all(
            color: isDark
                ? const Color(0xFF2A2A2A)
                : const Color(0xFFE5E7EB),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(
          Icons.add,
          color: AppColors.accent,
          size: 28,
        ),
      ),
    );
  }
}
