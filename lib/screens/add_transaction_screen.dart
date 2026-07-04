import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../models/transaction.dart';
import '../providers/transaction_provider.dart';
import '../providers/currency_provider.dart';
import '../widgets/responsive_layout.dart';
import '../l10n/app_localizations.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  TransactionType _selectedType = TransactionType.expense;
  TransactionCategory _selectedCategory = TransactionCategory.food;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  bool _isLoading = false;
  String? _titleError;
  String? _amountError;

  final List<TransactionCategory> _incomeCategories = [
    TransactionCategory.salary,
    TransactionCategory.bonuses,
    TransactionCategory.freelance,
    TransactionCategory.businessProfits,
    TransactionCategory.investmentIncome,
    TransactionCategory.benefits,
    TransactionCategory.governmentAssistance,
    TransactionCategory.otherIncome,
  ];

  final List<TransactionCategory> _expenseCategories = [
    TransactionCategory.housing,
    TransactionCategory.telecom,
    TransactionCategory.transportation,
    TransactionCategory.food,
    TransactionCategory.groceries,
    TransactionCategory.healthWellness,
    TransactionCategory.insurance,
    TransactionCategory.debtPayments,
    TransactionCategory.personalLifestyle,
    TransactionCategory.entertainment,
    TransactionCategory.familyDependents,
    TransactionCategory.savingsInvestments,
    TransactionCategory.giftsDonations,
    TransactionCategory.miscellaneous,
  ];

  List<TransactionCategory> get _currentCategories =>
      _selectedType == TransactionType.income
          ? _incomeCategories
          : _expenseCategories;

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _handleSubmit() async {
    final l10n = AppLocalizations.of(context);
    bool hasError = false;

    if (_titleController.text.trim().isEmpty) {
      setState(() => _titleError = l10n.nameRequired);
      hasError = true;
    } else {
      setState(() => _titleError = null);
    }

    if (_amountController.text.isEmpty ||
        (double.tryParse(_amountController.text) ?? 0) <= 0) {
      setState(() => _amountError = l10n.amountRequired);
      hasError = true;
    } else {
      setState(() => _amountError = null);
    }

    if (hasError) return;

    setState(() => _isLoading = true);

    try {
      final amount = double.parse(_amountController.text);
      await context.read<TransactionProvider>().addTransaction(
            title: _titleController.text.trim(),
            amount: amount,
            type: _selectedType,
            category: _selectedCategory,
            date: _selectedDate,
            note: _noteController.text.trim().isEmpty
                ? null
                : _noteController.text.trim(),
          );

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorOccurred)),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currency = context.watch<CurrencyProvider>().symbol;
    final l10n = AppLocalizations.of(context);
    final bottomPadding = MediaQuery.of(context).viewPadding.bottom;
    final isWeb = !ResponsiveLayout.isMobile(context);

    return Container(
      height: isWeb ? 700 : MediaQuery.of(context).size.height * 0.92,
      decoration: BoxDecoration(
        color: AppTheme.background(context),
        borderRadius: isWeb
            ? BorderRadius.circular(20)
            : const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          if (!isWeb)
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(top: 12),
              decoration: BoxDecoration(
                color: AppTheme.textTertiary(context),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          AppBar(
            backgroundColor: AppTheme.background(context),
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.close, color: AppTheme.textPrimary(context)),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              l10n.addTransaction,
              style: TextStyle(
                color: AppTheme.textPrimary(context),
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20, 0, 20, bottomPadding + 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppTheme.surface(context),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.border(context), width: 1),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedType = TransactionType.expense;
                                _selectedCategory = _expenseCategories.first;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: _selectedType == TransactionType.expense
                                    ? AppColors.expense
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.arrow_upward,
                                    color: _selectedType == TransactionType.expense
                                        ? Colors.white
                                        : AppTheme.textTertiary(context),
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    l10n.expense,
                                    style: TextStyle(
                                      color: _selectedType == TransactionType.expense
                                          ? Colors.white
                                          : AppTheme.textTertiary(context),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedType = TransactionType.income;
                                _selectedCategory = _incomeCategories.first;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: _selectedType == TransactionType.income
                                    ? AppColors.income
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.arrow_downward,
                                    color: _selectedType == TransactionType.income
                                        ? Colors.white
                                        : AppTheme.textTertiary(context),
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    l10n.income,
                                    style: TextStyle(
                                      color: _selectedType == TransactionType.income
                                          ? Colors.white
                                          : AppTheme.textTertiary(context),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.amount,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.surface(context),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _amountError != null ? AppColors.expense : AppTheme.border(context),
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary(context),
                      ),
                      decoration: InputDecoration(
                        prefixText: '$currency ',
                        prefixStyle: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: _selectedType == TransactionType.expense
                              ? AppColors.expense
                              : AppColors.income,
                        ),
                        border: InputBorder.none,
                        hintText: '0.00',
                        hintStyle: TextStyle(color: AppTheme.textTertiary(context)),
                      ),
                    ),
                  ),
                  if (_amountError != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        _amountError!,
                        style: const TextStyle(color: AppColors.expense, fontSize: 12),
                      ),
                    ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.surface(context),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _titleError != null ? AppColors.expense : AppTheme.border(context),
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: _titleController,
                      decoration: InputDecoration(
                        hintText: l10n.enterTitle,
                        hintStyle: TextStyle(color: AppTheme.textTertiary(context)),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                    ),
                  ),
                  if (_titleError != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        _titleError!,
                        style: const TextStyle(color: AppColors.expense, fontSize: 12),
                      ),
                    ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.category,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary(context),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _currentCategories.map((category) {
                      final isSelected = _selectedCategory == category;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? category.color.withValues(alpha: 0.2)
                                : AppTheme.surface(context),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSelected ? category.color : AppTheme.border(context),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                category.icon,
                                size: 18,
                                color: isSelected
                                    ? category.color
                                    : AppTheme.textTertiary(context),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _getCategoryName(category, l10n),
                                style: TextStyle(
                                  color: isSelected
                                      ? category.color
                                      : AppTheme.textSecondary(context),
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.date,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.surface(context),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.border(context), width: 1),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today, color: AppColors.accent),
                          const SizedBox(width: 12),
                          Text(
                            DateFormat('MMMM d, yyyy').format(_selectedDate),
                            style: TextStyle(
                              fontSize: 16,
                              color: AppTheme.textPrimary(context),
                            ),
                          ),
                          const Spacer(),
                          Icon(Icons.chevron_right, color: AppTheme.textTertiary(context)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.noteOptional,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary(context),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.surface(context),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.border(context), width: 1),
                    ),
                    child: TextField(
                      controller: _noteController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: l10n.addNote,
                        hintStyle: TextStyle(color: AppTheme.textTertiary(context)),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleSubmit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.black,
                              ),
                            )
                          : Text(
                              l10n.addTransaction,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getCategoryName(TransactionCategory category, AppLocalizations l10n) {
    switch (category) {
      case TransactionCategory.salary:
        return l10n.categorySalary;
      case TransactionCategory.bonuses:
        return l10n.categoryBonuses;
      case TransactionCategory.freelance:
        return l10n.categoryFreelance;
      case TransactionCategory.businessProfits:
        return l10n.categoryBusinessProfits;
      case TransactionCategory.investmentIncome:
        return l10n.categoryInvestmentIncome;
      case TransactionCategory.benefits:
        return l10n.categoryBenefits;
      case TransactionCategory.governmentAssistance:
        return l10n.categoryGovernmentAssistance;
      case TransactionCategory.otherIncome:
        return l10n.categoryOtherIncome;
      case TransactionCategory.housing:
        return l10n.categoryHousing;
      case TransactionCategory.telecom:
        return l10n.categoryTelecom;
      case TransactionCategory.transportation:
        return l10n.categoryTransportation;
      case TransactionCategory.food:
        return l10n.categoryFood;
      case TransactionCategory.groceries:
        return l10n.categoryGroceries;
      case TransactionCategory.healthWellness:
        return l10n.categoryHealthWellness;
      case TransactionCategory.insurance:
        return l10n.categoryInsurance;
      case TransactionCategory.debtPayments:
        return l10n.categoryDebtPayments;
      case TransactionCategory.personalLifestyle:
        return l10n.categoryPersonalLifestyle;
      case TransactionCategory.entertainment:
        return l10n.categoryEntertainment;
      case TransactionCategory.familyDependents:
        return l10n.categoryFamilyDependents;
      case TransactionCategory.savingsInvestments:
        return l10n.categorySavingsInvestments;
      case TransactionCategory.giftsDonations:
        return l10n.categoryGiftsDonations;
      case TransactionCategory.miscellaneous:
        return l10n.categoryMiscellaneous;
    }
  }
}
