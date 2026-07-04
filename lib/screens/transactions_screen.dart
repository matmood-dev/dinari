import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../models/transaction.dart';
import '../providers/transaction_provider.dart';
import '../providers/currency_provider.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/responsive_layout.dart';
import '../l10n/app_localizations.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int? _selectedYear;
  int? _selectedMonth;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    final now = DateTime.now();
    _selectedYear = now.year;
    _selectedMonth = now.month;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Transaction> _filterByDate(List<Transaction> transactions) {
    return transactions.where((t) {
      if (_selectedYear != null && t.date.year != _selectedYear) return false;
      if (_selectedMonth != null && t.date.month != _selectedMonth) return false;
      return true;
    }).toList();
  }

  Set<int> _availableYears(List<Transaction> transactions) {
    return transactions.map((t) => t.date.year).toSet();
  }

  Set<int> _availableMonths(List<Transaction> transactions) {
    return transactions
        .where((t) => _selectedYear == null || t.date.year == _selectedYear)
        .map((t) => t.date.month)
        .toSet();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isWeb = !ResponsiveLayout.isMobile(context);

    return Scaffold(
      backgroundColor: AppTheme.background(context),
      body: SafeArea(
        child: Consumer<TransactionProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.accent),
              );
            }

            final allFiltered = _filterByDate(provider.transactions);

            final content = Column(
              children: [
                if (!isWeb) _buildHeader(context, l10n),
                _buildDateFilter(context, l10n, provider.transactions),
                _buildSummary(context, l10n, allFiltered),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildTransactionList(
                        context,
                        allFiltered,
                        provider,
                      ),
                      _buildTransactionList(
                        context,
                        allFiltered.where((t) => t.type == TransactionType.income).toList(),
                        provider,
                      ),
                      _buildTransactionList(
                        context,
                        allFiltered.where((t) => t.type == TransactionType.expense).toList(),
                        provider,
                      ),
                    ],
                  ),
                ),
              ],
            );

            if (isWeb) {
              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: ResponsiveLayout.contentMaxWidth(context)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: content,
                  ),
                ),
              );
            }

            return content;
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.transactions,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary(context),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.surface(context),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.border(context), width: 1),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(10),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.black,
              unselectedLabelColor: AppTheme.textSecondary(context),
              labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
              dividerColor: Colors.transparent,
              splashBorderRadius: BorderRadius.circular(10),
              tabs: [
                Tab(text: l10n.all),
                Tab(text: l10n.income),
                Tab(text: l10n.expenses),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateFilter(BuildContext context, AppLocalizations l10n, List<Transaction> allTransactions) {
    final availableYears = _availableYears(allTransactions).toList()..sort((a, b) => b.compareTo(a));
    final availableMonths = _availableMonths(allTransactions).toList()..sort();

    final monthNames = [
      '', l10n.january, l10n.february, l10n.march, l10n.april,
      l10n.may, l10n.june, l10n.july, l10n.august,
      l10n.september, l10n.october, l10n.november, l10n.december,
    ];

    return SizedBox(
      height: 96,
      child: Column(
        children: [
          const SizedBox(height: 12),
          SizedBox(
            height: 32,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: availableYears.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  final isSelected = _selectedYear == null;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(l10n.all),
                      selected: isSelected,
                      onSelected: (_) => setState(() => _selectedYear = null),
                      selectedColor: AppColors.accent,
                      backgroundColor: AppTheme.surface(context),
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.black : AppTheme.textSecondary(context),
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                      side: BorderSide(
                        color: isSelected ? AppColors.accent : AppTheme.border(context),
                      ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      showCheckmark: false,
                    ),
                  );
                }
                final year = availableYears[index - 1];
                final isSelected = _selectedYear == year;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('$year'),
                    selected: isSelected,
                    onSelected: (_) => setState(() {
                      _selectedYear = isSelected ? null : year;
                      _selectedMonth = null;
                    }),
                    selectedColor: AppColors.accent,
                    backgroundColor: AppTheme.surface(context),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.black : AppTheme.textSecondary(context),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    side: BorderSide(
                      color: isSelected ? AppColors.accent : AppTheme.border(context),
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    showCheckmark: false,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 32,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: availableMonths.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  final isSelected = _selectedMonth == null;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(l10n.all),
                      selected: isSelected,
                      onSelected: (_) => setState(() => _selectedMonth = null),
                      selectedColor: AppColors.accent,
                      backgroundColor: AppTheme.surface(context),
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.black : AppTheme.textSecondary(context),
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                      side: BorderSide(
                        color: isSelected ? AppColors.accent : AppTheme.border(context),
                      ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      showCheckmark: false,
                    ),
                  );
                }
                final month = availableMonths[index - 1];
                final isSelected = _selectedMonth == month;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(monthNames[month]),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedMonth = isSelected ? null : month),
                    selectedColor: AppColors.accent,
                    backgroundColor: AppTheme.surface(context),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.black : AppTheme.textSecondary(context),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    side: BorderSide(
                      color: isSelected ? AppColors.accent : AppTheme.border(context),
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    showCheckmark: false,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummary(BuildContext context, AppLocalizations l10n, List<Transaction> filtered) {
    final currency = context.watch<CurrencyProvider>().symbol;
    final income = filtered.where((t) => t.type == TransactionType.income).fold(0.0, (s, t) => s + t.amount);
    final expense = filtered.where((t) => t.type == TransactionType.expense).fold(0.0, (s, t) => s + t.amount);
    final balance = income - expense;

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accent.withValues(alpha: 0.1),
            AppColors.accent.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.2), width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildSummaryItem(
              context,
              l10n.income,
              '$currency ${income.toStringAsFixed(2)}',
              AppColors.income,
              Icons.arrow_downward_rounded,
            ),
          ),
          Container(width: 1, height: 40, color: AppTheme.border(context)),
          Expanded(
            child: _buildSummaryItem(
              context,
              l10n.expenses,
              '$currency ${expense.toStringAsFixed(2)}',
              AppColors.expense,
              Icons.arrow_upward_rounded,
            ),
          ),
          Container(width: 1, height: 40, color: AppTheme.border(context)),
          Expanded(
            child: _buildSummaryItem(
              context,
              l10n.totalBalance,
              '$currency ${balance.toStringAsFixed(2)}',
              balance >= 0 ? AppColors.income : AppColors.expense,
              balance >= 0 ? Icons.trending_up_rounded : Icons.trending_down_rounded,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(BuildContext context, String label, String amount, Color color, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: AppTheme.textTertiary(context),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          amount,
          style: TextStyle(
            fontSize: 13,
            color: color,
            fontWeight: FontWeight.bold,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildTransactionList(BuildContext context, List<Transaction> transactions, TransactionProvider provider) {
    final l10n = AppLocalizations.of(context);
    if (transactions.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.surface(context),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.receipt_long_rounded,
                  size: 48,
                  color: AppTheme.textTertiary(context),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                l10n.noTransactionsYet,
                style: TextStyle(
                  fontSize: 18,
                  color: AppTheme.textPrimary(context),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.tapToAddFirst,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textTertiary(context),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    final grouped = _groupTransactions(transactions);
    final keys = grouped.keys.toList();

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
      itemCount: keys.length,
      itemBuilder: (context, index) {
        final dateLabel = keys[index];
        final items = grouped[dateLabel]!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 4, top: 12, bottom: 8),
              child: Text(
                dateLabel,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textTertiary(context),
                  letterSpacing: 0.5,
                ),
              ),
            ),
            ...items.map((t) => TransactionTile(
              transaction: t,
              onDelete: () async {
                await provider.deleteTransaction(t.id);
                if (!mounted || !context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.transactionDeleted),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                );
              },
            )),
          ],
        );
      },
    );
  }

  Map<String, List<Transaction>> _groupTransactions(List<Transaction> transactions) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final weekAgo = today.subtract(const Duration(days: 7));

    final grouped = <String, List<Transaction>>{};
    final todayList = <Transaction>[];
    final yesterdayList = <Transaction>[];
    final weekList = <Transaction>[];
    final olderList = <Transaction>[];

    for (final t in transactions) {
      final date = DateTime(t.date.year, t.date.month, t.date.day);
      if (date == today) {
        todayList.add(t);
      } else if (date == yesterday) {
        yesterdayList.add(t);
      } else if (date.isAfter(weekAgo)) {
        weekList.add(t);
      } else {
        olderList.add(t);
      }
    }

    if (todayList.isNotEmpty) grouped['Today'] = todayList;
    if (yesterdayList.isNotEmpty) grouped['Yesterday'] = yesterdayList;
    if (weekList.isNotEmpty) grouped['This Week'] = weekList;
    if (olderList.isNotEmpty) grouped['Older'] = olderList;

    return grouped;
  }
}
