import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../theme/theme_provider.dart';
import '../providers/currency_provider.dart';
import '../services/auth_service.dart';
import 'profile_screen.dart';
import 'security_screen.dart';
import 'notifications_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Map<String, dynamic>? _profile;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final authService = context.read<AuthService>();
      final profile = await authService.getProfile();
      if (mounted) {
        setState(() {
          _profile = profile;
        });
        context.read<CurrencyProvider>().loadCurrency();
      }
    } catch (e) {
      if (mounted) {
        setState(() {});
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final authService = context.watch<AuthService>();
    final currencyProvider = context.watch<CurrencyProvider>();
    final isDark = themeProvider.isDark;

    final userName = _profile?['full_name'] ?? 'User';
    final userEmail = _profile?['email'] ?? authService.currentUser?.email ?? '';

    return Scaffold(
      backgroundColor: AppTheme.background(context),
      appBar: AppBar(
        backgroundColor: AppTheme.background(context),
        elevation: 0,
        title: Text(
          'Settings',
          style: TextStyle(
            color: AppTheme.textPrimary(context),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.card(context),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme.border(context),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(
                        userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary(context),
                          ),
                        ),
                        Text(
                          userEmail,
                          style: TextStyle(
                            color: AppTheme.textSecondary(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: AppTheme.textTertiary(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              'Account',
              [
                _buildNavigableItem(
                    context, Icons.person_outline, 'Profile', 'Edit your profile',
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()))),
                _buildNavigableItem(
                    context, Icons.lock_outline, 'Security', 'Change password',
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SecurityScreen()))),
                _buildNavigableItem(context, Icons.notifications_outlined,
                    'Notifications', 'Coming soon',
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()))),
              ],
            ),
            const SizedBox(height: 16),
            _buildSection(
              context,
              'Preferences',
              [
                _buildCurrencyPicker(context, currencyProvider),
                _buildDarkModeToggle(context, isDark, themeProvider),
                _buildSettingItem(
                    context, Icons.language, 'Language', 'English'),
              ],
            ),
            const SizedBox(height: 16),
            _buildSection(
              context,
              'Data',
              [
                _buildSettingItem(
                    context, Icons.download, 'Export Data', 'Download CSV'),
                _buildSettingItem(
                    context, Icons.backup, 'Backup', 'Cloud backup'),
                _buildSettingItem(context, Icons.restore, 'Restore',
                    'Restore from backup'),
              ],
            ),
            const SizedBox(height: 16),
            _buildSection(
              context,
              'About',
              [
                _buildSettingItem(context, Icons.info_outline,
                    'About Dinari', 'Version 1.0.0'),
                _buildSettingItem(
                    context, Icons.star_outline, 'Rate App', 'Leave a review'),
                _buildSettingItem(
                    context, Icons.help_outline, 'Help & Support', 'Get help'),
              ],
            ),
            const SizedBox(height: 24),
            Center(
              child: TextButton(
                onPressed: () async {
                  await authService.signOut();
                },
                child: const Text(
                  'Sign Out',
                  style: TextStyle(
                    color: AppColors.expense,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.card(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.border(context),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.textTertiary(context),
              ),
            ),
          ),
          ...items,
        ],
      ),
    );
  }

  Widget _buildSettingItem(
      BuildContext context, IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.accent, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: AppTheme.textPrimary(context),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: AppTheme.textTertiary(context),
          fontSize: 12,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: AppTheme.textTertiary(context),
      ),
    );
  }

  Widget _buildNavigableItem(
      BuildContext context, IconData icon, String title, String subtitle, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.accent, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: AppTheme.textPrimary(context),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: AppTheme.textTertiary(context),
          fontSize: 12,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: AppTheme.textTertiary(context),
      ),
      onTap: onTap,
    );
  }

  Widget _buildCurrencyPicker(BuildContext context, CurrencyProvider currencyProvider) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.attach_money, color: AppColors.accent, size: 20),
      ),
      title: Text(
        'Currency',
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: AppTheme.textPrimary(context),
        ),
      ),
      subtitle: Text(
        '${currencyProvider.selectedCurrency.code} (${currencyProvider.selectedCurrency.symbol})',
        style: TextStyle(
          color: AppTheme.textTertiary(context),
          fontSize: 12,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: AppTheme.textTertiary(context),
      ),
      onTap: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: AppTheme.surface(context),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppTheme.textTertiary(context),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Select Currency',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary(context),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...CurrencyProvider.availableCurrencies.map((currency) {
                    final isSelected = currency.code == currencyProvider.selectedCurrency.code;
                    return ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.accent.withValues(alpha: 0.2)
                              : AppTheme.card(context),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected ? AppColors.accent : AppTheme.border(context),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          currency.symbol,
                          style: TextStyle(
                            color: isSelected ? AppColors.accent : AppTheme.textPrimary(context),
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      title: Text(
                        currency.code,
                        style: TextStyle(
                          color: AppTheme.textPrimary(context),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        currency.name,
                        style: TextStyle(
                          color: AppTheme.textTertiary(context),
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(Icons.check_circle, color: AppColors.accent)
                          : null,
                      onTap: () {
                        currencyProvider.setCurrency(currency);
                        Navigator.pop(context);
                      },
                    );
                  }),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDarkModeToggle(
      BuildContext context, bool isDark, ThemeProvider themeProvider) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
        ),
        child:
            const Icon(Icons.dark_mode_outlined, color: AppColors.accent, size: 20),
      ),
      title: Text(
        'Dark Mode',
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: AppTheme.textPrimary(context),
        ),
      ),
      subtitle: Text(
        isDark ? 'On' : 'Off',
        style: TextStyle(
          color: AppTheme.textTertiary(context),
          fontSize: 12,
        ),
      ),
      trailing: Switch(
        value: isDark,
        onChanged: (_) => themeProvider.toggleTheme(),
        activeThumbColor: AppColors.accent,
        activeTrackColor: AppColors.accent.withValues(alpha: 0.3),
        inactiveThumbColor: AppTheme.textTertiary(context),
        inactiveTrackColor: AppTheme.border(context),
      ),
    );
  }
}
