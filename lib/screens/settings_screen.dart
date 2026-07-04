import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../theme/theme_provider.dart';
import '../services/auth_service.dart';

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
                _buildSettingItem(
                    context, Icons.person_outline, 'Profile', 'Edit your profile'),
                _buildSettingItem(
                    context, Icons.lock_outline, 'Security', 'Change password'),
                _buildSettingItem(context, Icons.notifications_outlined,
                    'Notifications', 'Manage alerts'),
              ],
            ),
            const SizedBox(height: 16),
            _buildSection(
              context,
              'Preferences',
              [
                _buildSettingItem(
                    context, Icons.attach_money, 'Currency', 'USD (\$)'),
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
