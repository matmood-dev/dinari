import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../models/transaction.dart';
import '../providers/transaction_provider.dart';
import '../widgets/transaction_tile.dart';
import '../l10n/app_localizations.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  TransactionType? _filterType;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppTheme.background(context),
      appBar: AppBar(
        backgroundColor: AppTheme.background(context),
        elevation: 0,
        title: Text(
          l10n.transactions,
          style: TextStyle(
            color: AppTheme.textPrimary(context),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list, color: AppTheme.textPrimary(context)),
            onPressed: () {
              _showFilterSheet();
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.accent,
          labelColor: AppColors.accent,
          unselectedLabelColor: AppTheme.textTertiary(context),
          tabs: [
            Tab(text: l10n.all),
            Tab(text: l10n.income),
            Tab(text: l10n.expenses),
          ],
        ),
      ),
      body: Consumer<TransactionProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            );
          }

          final allTransactions = provider.transactions;
          final incomeTransactions = provider.incomeTransactions;
          final expenseTransactions = provider.expenseTransactions;

          return TabBarView(
            controller: _tabController,
            children: [
              _buildTransactionList(context, allTransactions),
              _buildTransactionList(context, incomeTransactions),
              _buildTransactionList(context, expenseTransactions),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTransactionList(BuildContext context, List<Transaction> transactions) {
    final l10n = AppLocalizations.of(context);
    if (transactions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long,
              size: 64,
              color: AppTheme.textTertiary(context),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noTransactionsYet,
              style: TextStyle(
                fontSize: 18,
                color: AppTheme.textTertiary(context),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        return TransactionTile(transaction: transactions[index]);
      },
    );
  }

  void _showFilterSheet() {
    final l10n = AppLocalizations.of(context);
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
                l10n.filterTransactions,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary(context),
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.card(context),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppTheme.border(context),
                      width: 1,
                    ),
                  ),
                  child: const Icon(Icons.all_inclusive, color: AppColors.accent),
                ),
                title: Text(
                  l10n.allTransactions,
                  style: TextStyle(color: AppTheme.textPrimary(context)),
                ),
                trailing: _filterType == null
                    ? const Icon(Icons.check, color: AppColors.accent)
                    : null,
                onTap: () {
                  setState(() => _filterType = null);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.income.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.arrow_downward, color: AppColors.income),
                ),
                title: Text(
                  l10n.incomeOnly,
                  style: TextStyle(color: AppTheme.textPrimary(context)),
                ),
                trailing: _filterType == TransactionType.income
                    ? const Icon(Icons.check, color: AppColors.income)
                    : null,
                onTap: () {
                  setState(() => _filterType = TransactionType.income);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.expense.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.arrow_upward, color: AppColors.expense),
                ),
                title: Text(
                  l10n.expensesOnly,
                  style: TextStyle(color: AppTheme.textPrimary(context)),
                ),
                trailing: _filterType == TransactionType.expense
                    ? const Icon(Icons.check, color: AppColors.expense)
                    : null,
                onTap: () {
                  setState(() => _filterType = TransactionType.expense);
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
