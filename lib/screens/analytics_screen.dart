import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../models/transaction.dart';
import '../providers/transaction_provider.dart';
import '../providers/currency_provider.dart';
import '../widgets/responsive_layout.dart';
import '../l10n/app_localizations.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isWeb = !ResponsiveLayout.isMobile(context);

    return Scaffold(
      backgroundColor: AppTheme.background(context),
      body: SafeArea(
        child: Consumer2<TransactionProvider, CurrencyProvider>(
          builder: (context, provider, currency, _) {
            if (provider.isLoading) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.accent),
              );
            }

            final content = SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20, isWeb ? 24 : 20, 20, isWeb ? 24 : 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isWeb) ...[
                    Text(
                      l10n.analytics,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary(context),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.yourFinancialInsights,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.textSecondary(context),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                  _buildPeriodSelector(context, l10n),
                  const SizedBox(height: 24),
                  _buildSpendingOverview(context, provider, l10n),
                  const SizedBox(height: 24),
                  _buildCategoryBreakdown(context, provider, currency.symbol),
                  const SizedBox(height: 24),
                  _buildIncomeVsExpense(context, provider, currency.symbol, l10n),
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
          },
        ),
      ),
    );
  }

  Widget _buildPeriodSelector(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppTheme.surface(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border(context), width: 1),
      ),
      child: Row(
        children: [
          _buildPeriodChip(context, l10n.week, false),
          _buildPeriodChip(context, l10n.month, true),
          _buildPeriodChip(context, l10n.year, false),
        ],
      ),
    );
  }

  Widget _buildPeriodChip(BuildContext context, String label, bool isSelected) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.black : AppTheme.textSecondary(context),
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSpendingOverview(BuildContext context, TransactionProvider provider, AppLocalizations l10n) {
    final data = _getWeeklySpending(provider, l10n);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.card(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border(context), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.spendingOverview,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary(context),
            ),
          ),
          const SizedBox(height: 20),
          _buildBarChart(context, data),
        ],
      ),
    );
  }

  List<(String, double)> _getWeeklySpending(TransactionProvider provider, AppLocalizations l10n) {
    final now = DateTime.now();
    final days = [l10n.monday, l10n.tuesday, l10n.wednesday, l10n.thursday, l10n.friday, l10n.saturday, l10n.sunday];
    final dailyTotals = List.filled(7, 0.0);

    for (final t in provider.expenseTransactions) {
      final diff = now.difference(t.date).inDays;
      if (diff < 7) {
        final dayIndex = (now.weekday - 1 - diff) % 7;
        dailyTotals[dayIndex < 0 ? dayIndex + 7 : dayIndex] += t.amount;
      }
    }

    final maxVal = dailyTotals.reduce((a, b) => a > b ? a : b);
    if (maxVal == 0) {
      return List.generate(7, (i) => (days[i], 0.0));
    }

    return List.generate(7, (i) => (days[i], dailyTotals[i] / maxVal));
  }

  Widget _buildBarChart(BuildContext context, List<(String, double)> data) {
    return SizedBox(
      height: 140,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: data.map((item) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Container(
                      height: 100 * (item.$2 > 0 ? item.$2 : 0.05),
                      decoration: BoxDecoration(
                        color: item.$2 > 0
                            ? AppColors.accent.withValues(alpha: 0.8)
                            : AppTheme.border(context),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.$1,
                    style: TextStyle(
                      color: AppTheme.textTertiary(context),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCategoryBreakdown(BuildContext context, TransactionProvider provider, String symbol) {
    final spendingByCategory = provider.spendingByCategory;
    final totalExpense = provider.totalExpense;

    if (spendingByCategory.isEmpty) {
      return _buildEmptyCard(context, AppLocalizations.of(context).byCategory);
    }

    final categoryData = spendingByCategory.entries.map((e) {
      final percentage = totalExpense > 0 ? e.value / totalExpense : 0.0;
      return (e.key.name, e.value, percentage, e.key.color);
    }).toList()
      ..sort((a, b) => b.$2.compareTo(a.$2));

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.card(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border(context), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).byCategory,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary(context),
            ),
          ),
          const SizedBox(height: 16),
          ...categoryData.map((cat) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        cat.$1,
                        style: TextStyle(
                          color: AppTheme.textSecondary(context),
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        '$symbol ${cat.$2.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: AppTheme.textPrimary(context),
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: cat.$3,
                      backgroundColor: AppTheme.border(context),
                      valueColor: AlwaysStoppedAnimation(cat.$4),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildIncomeVsExpense(BuildContext context, TransactionProvider provider, String symbol, AppLocalizations l10n) {
    final netSavings = provider.totalIncome - provider.totalExpense;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.card(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border(context), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.incomeVsExpenses,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary(context),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildStatCard(context, l10n.income, '$symbol ${provider.totalIncome.toStringAsFixed(2)}', AppColors.income),
              const SizedBox(width: 12),
              _buildStatCard(context, l10n.expenses, '$symbol ${provider.totalExpense.toStringAsFixed(2)}', AppColors.expense),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (netSavings >= 0 ? AppColors.income : AppColors.expense).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  netSavings >= 0 ? Icons.trending_up : Icons.trending_down,
                  color: netSavings >= 0 ? AppColors.income : AppColors.expense,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.netSavings('$symbol ${netSavings.toStringAsFixed(2)}'),
                  style: TextStyle(
                    color: netSavings >= 0 ? AppColors.income : AppColors.expense,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String amount, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: color.withValues(alpha: 0.8),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              amount,
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyCard(BuildContext context, String title) {
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.card(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border(context), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary(context),
            ),
          ),
          const SizedBox(height: 32),
          Center(
            child: Text(
              l10n.noDataAvailable,
              style: TextStyle(
                color: AppTheme.textTertiary(context),
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
