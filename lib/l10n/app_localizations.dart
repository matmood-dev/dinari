import 'package:flutter/material.dart';
import 'app_en.dart';
import 'app_ar.dart';

abstract class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('ar'),
  ];

  static AppLocalizations _fromLocale(Locale locale) {
    if (locale.languageCode == 'ar') {
      return AppLocalizationsAr();
    }
    return AppLocalizationsEn();
  }

  String get appName;
  String get user;

  String get greetingMorning;
  String get greetingAfternoon;
  String get greetingEvening;

  String get navDashboard;
  String get navTransactions;
  String get navAnalytics;
  String get navSettings;

  String get totalBalance;
  String get income;
  String get expenses;
  String get recentTransactions;
  String get seeAll;
  String get noTransactionsYet;
  String get tapToAddFirst;
  String get transactionDeleted;
  String get deleteTransaction;
  String get deleteTransactionConfirm;
  String get cancel;
  String get delete;

  String get welcomeBack;
  String get signInToAccount;
  String get email;
  String get enterEmail;
  String get emailRequired;
  String get enterValidEmail;
  String get password;
  String get enterPassword;
  String get passwordRequired;
  String get passwordMinLength;
  String get signIn;
  String get dontHaveAccount;
  String get signUp;
  String get invalidEmailOrPassword;
  String get errorOccurred;

  String get createAccount;
  String get startTracking;
  String get fullName;
  String get enterFullName;
  String get nameRequired;
  String get amountRequired;
  String get createPassword;
  String get confirmPassword;
  String get confirmPasswordHint;
  String get pleaseConfirmPassword;
  String get passwordsDoNotMatch;
  String get accountAlreadyExists;
  String get accountCreated;
  String get alreadyHaveAccount;

  String get transactions;
  String get all;
  String get incomeOnly;
  String get expensesOnly;
  String get filterTransactions;
  String get allTransactions;

  String get addTransaction;
  String get expense;
  String get amount;
  String get title;
  String get enterTitle;
  String get category;
  String get date;
  String get noteOptional;
  String get addNote;

  String get analytics;
  String get yourFinancialInsights;
  String get week;
  String get month;
  String get year;
  String get spendingOverview;
  String get byCategory;
  String get incomeVsExpenses;
  String netSavings(String amount);
  String get noDataAvailable;
  String get monday;
  String get tuesday;
  String get wednesday;
  String get thursday;
  String get friday;
  String get saturday;
  String get sunday;

  String get settings;
  String get account;
  String get profile;
  String get editYourProfile;
  String get security;
  String get changePassword;
  String get notifications;
  String get comingSoon;
  String get preferences;
  String get language;
  String get english;
  String get arabic;
  String get data;
  String get exportData;
  String get exportFailed;
  String get downloadCsv;
  String get backup;
  String get cloudBackup;
  String get restore;
  String get restoreFromBackup;
  String get about;
  String get aboutDinari;
  String get version;
  String get rateApp;
  String get leaveReview;
  String get helpSupport;
  String get getHelp;
  String get signOut;
  String get currency;
  String get selectCurrency;
  String get darkMode;
  String get on;
  String get off;

  String get editProfile;
  String get profileUpdated;
  String get failedToUpdateProfile;
  String get saveChanges;

  String get securityTitle;
  String get changePasswordTitle;
  String get updatePasswordRegularly;
  String get currentPassword;
  String get enterCurrentPassword;
  String get currentPasswordRequired;
  String get newPassword;
  String get enterNewPassword;
  String get newPasswordRequired;
  String get confirmNewPassword;
  String get confirmNewPasswordHint;
  String get pleaseConfirmNewPassword;
  String get updatePassword;
  String get passwordUpdated;
  String get currentPasswordIncorrect;
  String get failedToUpdatePassword;

  String get notificationsTitle;
  String get comingSoonTitle;
  String get notificationsDescription;
  String get stayTuned;

  String get categorySalary;
  String get categoryBonuses;
  String get categoryFreelance;
  String get categoryBusinessProfits;
  String get categoryInvestmentIncome;
  String get categoryBenefits;
  String get categoryGovernmentAssistance;
  String get categoryOtherIncome;
  String get categoryHousing;
  String get categoryTelecom;
  String get categoryTransportation;
  String get categoryFood;
  String get categoryGroceries;
  String get categoryHealthWellness;
  String get categoryInsurance;
  String get categoryDebtPayments;
  String get categoryPersonalLifestyle;
  String get categoryEntertainment;
  String get categoryFamilyDependents;
  String get categorySavingsInvestments;
  String get categoryGiftsDonations;
  String get categoryMiscellaneous;

  String get january;
  String get february;
  String get march;
  String get april;
  String get may;
  String get june;
  String get july;
  String get august;
  String get september;
  String get october;
  String get november;
  String get december;

  String get thisMonth;
  String get lastMonth;
  String get spendingSummary;
  String get topCategories;
  String get noSpendingYet;
  String get savingsRate;
  String get monthlyTrend;
  String get thisWeek;
  String get quickOverview;
  String get totalThisMonth;
  String get totalLastMonth;
  String get comparedToLastMonth;
  String get noIncomeYet;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations._fromLocale(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
