import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../theme/theme_provider.dart';
import '../providers/currency_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/transaction_provider.dart';
import '../services/auth_service.dart';
import '../services/backup_service.dart';
import '../widgets/responsive_layout.dart';
import '../l10n/app_localizations.dart';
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
  final BackupService _backupService = BackupService();
  BackupInfo? _backupInfo;

  @override
  void initState() {
    super.initState();
    _loadProfile();
    _loadBackupInfo();
  }

  Future<void> _loadBackupInfo() async {
    try {
      final info = await _backupService.getBackupInfo();
      if (mounted) setState(() => _backupInfo = info);
    } catch (_) {}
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
    final l10n = AppLocalizations.of(context);
    final themeProvider = context.watch<ThemeProvider>();
    final authService = context.watch<AuthService>();
    final currencyProvider = context.watch<CurrencyProvider>();
    final localeProvider = context.watch<LocaleProvider>();
    final isDark = themeProvider.isDark;
    final isWeb = !ResponsiveLayout.isMobile(context);

    final userName = _profile?['full_name'] ?? l10n.user;
    final userEmail = _profile?['email'] ?? authService.currentUser?.email ?? '';

    return Scaffold(
      backgroundColor: AppTheme.background(context),
      appBar: isWeb
          ? null
          : AppBar(
              backgroundColor: AppTheme.background(context),
              elevation: 0,
              title: Text(
                l10n.settings,
                style: TextStyle(
                  color: AppTheme.textPrimary(context),
                  fontWeight: FontWeight.bold,
                ),
              ),
              centerTitle: true,
            ),
      body: _buildBody(context, l10n, themeProvider, authService, currencyProvider, localeProvider, isDark, userName, userEmail, isWeb),
    );
  }

  Widget _buildBody(BuildContext context, AppLocalizations l10n, ThemeProvider themeProvider, AuthService authService, CurrencyProvider currencyProvider, LocaleProvider localeProvider, bool isDark, String userName, String userEmail, bool isWeb) {
    final content = SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, isWeb ? 24 : 20, 20, isWeb ? 24 : 120),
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
                      userName.isNotEmpty ? userName[0].toUpperCase() : l10n.user[0],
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
            l10n.account,
            [
              _buildNavigableItem(
                  context, Icons.person_outline, l10n.profile, l10n.editYourProfile,
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()))),
              _buildNavigableItem(
                  context, Icons.lock_outline, l10n.security, l10n.changePassword,
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SecurityScreen()))),
              _buildNavigableItem(context, Icons.notifications_outlined,
                  l10n.notifications, l10n.comingSoon,
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()))),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            context,
            l10n.preferences,
            [
              _buildCurrencyPicker(context, currencyProvider),
              _buildDarkModeToggle(context, isDark, themeProvider),
              _buildLanguagePicker(context, localeProvider),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            context,
            l10n.data,
            [
              _buildNavigableItem(
                  context, Icons.download, l10n.exportData, l10n.downloadCsv,
                  () => _handleExport(context)),
              _buildNavigableItem(
                  context, Icons.backup, l10n.backup,
                  _backupInfo != null
                      ? '${l10n.cloudBackup} (${_formatDate(_backupInfo!.lastBackup)})'
                      : l10n.cloudBackup,
                  () => _handleBackup(context)),
              _buildNavigableItem(context, Icons.restore, l10n.restore,
                  l10n.restoreFromBackup, () => _handleRestore(context)),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            context,
            l10n.about,
            [
              _buildSettingItem(context, Icons.info_outline,
                  l10n.aboutDinari, l10n.version),
              _buildSettingItem(
                  context, Icons.star_outline, l10n.rateApp, l10n.leaveReview),
              _buildSettingItem(
                  context, Icons.help_outline, l10n.helpSupport, l10n.getHelp),
            ],
          ),
          const SizedBox(height: 24),
          Center(
            child: TextButton(
              onPressed: () async {
                await authService.signOut();
              },
              child: Text(
                l10n.signOut,
                style: const TextStyle(
                  color: AppColors.expense,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );

    if (isWeb) {
      return Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: ResponsiveLayout.contentMaxWidth(context)),
          child: content,
        ),
      );
    }

    return content;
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
      child: Material(
        color: Colors.transparent,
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
    final l10n = AppLocalizations.of(context);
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
        l10n.currency,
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
                    l10n.selectCurrency,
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

  Widget _buildLanguagePicker(BuildContext context, LocaleProvider localeProvider) {
    final l10n = AppLocalizations.of(context);
    final currentLang = localeProvider.isArabic ? l10n.arabic : l10n.english;
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.language, color: AppColors.accent, size: 20),
      ),
      title: Text(
        l10n.language,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: AppTheme.textPrimary(context),
        ),
      ),
      subtitle: Text(
        currentLang,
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
                    l10n.language,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary(context),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: !localeProvider.isArabic
                            ? AppColors.accent.withValues(alpha: 0.2)
                            : AppTheme.card(context),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: !localeProvider.isArabic ? AppColors.accent : AppTheme.border(context),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        'EN',
                        style: TextStyle(
                          color: !localeProvider.isArabic ? AppColors.accent : AppTheme.textPrimary(context),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    title: Text(
                      l10n.english,
                      style: TextStyle(
                        color: AppTheme.textPrimary(context),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: !localeProvider.isArabic
                        ? const Icon(Icons.check_circle, color: AppColors.accent)
                        : null,
                    onTap: () {
                      localeProvider.setLocale(const Locale('en'));
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: localeProvider.isArabic
                            ? AppColors.accent.withValues(alpha: 0.2)
                            : AppTheme.card(context),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: localeProvider.isArabic ? AppColors.accent : AppTheme.border(context),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        'ع',
                        style: TextStyle(
                          color: localeProvider.isArabic ? AppColors.accent : AppTheme.textPrimary(context),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    title: Text(
                      l10n.arabic,
                      style: TextStyle(
                        color: AppTheme.textPrimary(context),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: localeProvider.isArabic
                        ? const Icon(Icons.check_circle, color: AppColors.accent)
                        : null,
                    onTap: () {
                      localeProvider.setLocale(const Locale('ar'));
                      Navigator.pop(context);
                    },
                  ),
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
    final l10n = AppLocalizations.of(context);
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
        l10n.darkMode,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: AppTheme.textPrimary(context),
        ),
      ),
      subtitle: Text(
        isDark ? l10n.on : l10n.off,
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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _handleExport(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final provider = context.read<TransactionProvider>();
    if (provider.transactions.isEmpty) {
      if (mounted && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.noTransactionsYet)),
        );
      }
      return;
    }
    try {
      await _backupService.exportToCsv(provider.transactions);
    } catch (e) {
      if (mounted && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.exportFailed)),
        );
      }
    }
  }

  Future<void> _handleBackup(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final provider = context.read<TransactionProvider>();
    try {
      final date = await _backupService.backup(provider.transactions);
      if (mounted && context.mounted) {
        setState(() => _backupInfo = BackupInfo(lastBackup: date!));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.backup} ✓')),
        );
      }
    } catch (e) {
      if (mounted && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorOccurred)),
        );
      }
    }
  }

  Future<void> _handleRestore(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.card(context),
        title: Text(l10n.restore, style: TextStyle(color: AppTheme.textPrimary(context))),
        content: Text(
          l10n.restoreFromBackup,
          style: TextStyle(color: AppTheme.textSecondary(context)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.off, style: TextStyle(color: AppTheme.textTertiary(context))),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.restore, style: const TextStyle(color: AppColors.accent)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted || !context.mounted) return;

    try {
      final transactions = await _backupService.restore();
      await _backupService.clearTransactions();
      await _backupService.insertTransactions(transactions);
      if (!mounted || !context.mounted) return;
      await context.read<TransactionProvider>().loadTransactions();
      if (!mounted || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${l10n.restore} ✓')),
      );
    } catch (e) {
      if (mounted && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorOccurred)),
        );
      }
    }
  }
}
