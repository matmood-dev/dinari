import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/currency_provider.dart';
import '../providers/locale_provider.dart';
import '../theme/theme_provider.dart';
import '../l10n/app_localizations.dart';

class WebTopBar extends StatelessWidget {
  final String title;
  final VoidCallback? onNotificationsTap;

  const WebTopBar({
    super.key,
    required this.title,
    this.onNotificationsTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currencyProvider = context.watch<CurrencyProvider>();
    final localeProvider = context.watch<LocaleProvider>();
    final themeProvider = context.watch<ThemeProvider>();

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppTheme.surface(context),
        border: Border(
          bottom: BorderSide(color: AppTheme.border(context), width: 1),
        ),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary(context),
            ),
          ),
          const Spacer(),
          _buildCurrencyDropdown(context, currencyProvider, l10n),
          const SizedBox(width: 16),
          _buildLanguageDropdown(context, localeProvider, l10n),
          const SizedBox(width: 16),
          _buildThemeToggle(context, themeProvider, l10n),
          const SizedBox(width: 16),
          _buildNotificationButton(context, l10n),
        ],
      ),
    );
  }

  Widget _buildCurrencyDropdown(
    BuildContext context,
    CurrencyProvider currencyProvider,
    AppLocalizations l10n,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.card(context),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.border(context), width: 1),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: currencyProvider.selectedCurrency.code,
          isDense: true,
          dropdownColor: AppTheme.card(context),
          icon: Icon(Icons.keyboard_arrow_down, color: AppTheme.textSecondary(context), size: 18),
          items: CurrencyProvider.availableCurrencies.map((currency) {
            return DropdownMenuItem(
              value: currency.code,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    currency.symbol,
                    style: TextStyle(
                      color: AppColors.accent,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    currency.code,
                    style: TextStyle(
                      color: AppTheme.textPrimary(context),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (code) {
            if (code != null) {
              final currency = CurrencyProvider.availableCurrencies.firstWhere(
                (c) => c.code == code,
              );
              currencyProvider.setCurrency(currency);
            }
          },
        ),
      ),
    );
  }

  Widget _buildLanguageDropdown(
    BuildContext context,
    LocaleProvider localeProvider,
    AppLocalizations l10n,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.card(context),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.border(context), width: 1),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: localeProvider.isArabic ? 'ar' : 'en',
          isDense: true,
          dropdownColor: AppTheme.card(context),
          icon: Icon(Icons.keyboard_arrow_down, color: AppTheme.textSecondary(context), size: 18),
          items: [
            DropdownMenuItem(
              value: 'en',
              child: Text(
                'EN',
                style: TextStyle(
                  color: AppTheme.textPrimary(context),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            DropdownMenuItem(
              value: 'ar',
              child: Text(
                'ع',
                style: TextStyle(
                  color: AppTheme.textPrimary(context),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
          onChanged: (code) {
            if (code != null) {
              localeProvider.setLocale(Locale(code));
            }
          },
        ),
      ),
    );
  }

  Widget _buildThemeToggle(
    BuildContext context,
    ThemeProvider themeProvider,
    AppLocalizations l10n,
  ) {
    return GestureDetector(
      onTap: () => themeProvider.toggleTheme(),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.card(context),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppTheme.border(context), width: 1),
        ),
        child: Icon(
          themeProvider.isDark ? Icons.light_mode : Icons.dark_mode,
          color: AppTheme.textSecondary(context),
          size: 20,
        ),
      ),
    );
  }

  Widget _buildNotificationButton(BuildContext context, AppLocalizations l10n) {
    return GestureDetector(
      onTap: onNotificationsTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.card(context),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppTheme.border(context), width: 1),
        ),
        child: Icon(
          Icons.notifications_outlined,
          color: AppTheme.textSecondary(context),
          size: 20,
        ),
      ),
    );
  }
}
