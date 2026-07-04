import 'package:flutter/material.dart';
import 'app_localizations.dart';

class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn() : super(const Locale('en'));

  @override
  String get appName => 'Dinari';
  @override
  String get user => 'User';

  @override
  String get greetingMorning => 'Good Morning';
  @override
  String get greetingAfternoon => 'Good Afternoon';
  @override
  String get greetingEvening => 'Good Evening';

  @override
  String get navDashboard => 'Dashboard';
  @override
  String get navTransactions => 'Transactions';
  @override
  String get navAnalytics => 'Analytics';
  @override
  String get navSettings => 'Settings';

  @override
  String get totalBalance => 'Total Balance';
  @override
  String get income => 'Income';
  @override
  String get expenses => 'Expenses';
  @override
  String get recentTransactions => 'Recent Transactions';
  @override
  String get seeAll => 'See All';
  @override
  String get noTransactionsYet => 'No transactions yet';
  @override
  String get tapToAddFirst => 'Tap + to add your first transaction';
  @override
  String get transactionDeleted => 'Transaction deleted';
  @override
  String get deleteTransaction => 'Delete Transaction';
  @override
  String get deleteTransactionConfirm => 'Are you sure you want to delete this transaction?';
  @override
  String get cancel => 'Cancel';
  @override
  String get delete => 'Delete';

  @override
  String get welcomeBack => 'Welcome Back';
  @override
  String get signInToAccount => 'Sign in to your account';
  @override
  String get email => 'Email';
  @override
  String get enterEmail => 'Enter your email';
  @override
  String get emailRequired => 'Email is required';
  @override
  String get enterValidEmail => 'Enter a valid email';
  @override
  String get password => 'Password';
  @override
  String get enterPassword => 'Enter your password';
  @override
  String get passwordRequired => 'Password is required';
  @override
  String get passwordMinLength => 'Password must be at least 6 characters';
  @override
  String get signIn => 'Sign In';
  @override
  String get dontHaveAccount => "Don't have an account? ";
  @override
  String get signUp => 'Sign Up';
  @override
  String get invalidEmailOrPassword => 'Invalid email or password';
  @override
  String get errorOccurred => 'An error occurred. Please try again.';

  @override
  String get createAccount => 'Create Account';
  @override
  String get startTracking => 'Start tracking your finances';
  @override
  String get fullName => 'Full Name';
  @override
  String get enterFullName => 'Enter your full name';
  @override
  String get nameRequired => 'Name is required';
  @override
  String get amountRequired => 'Amount is required';
  @override
  String get createPassword => 'Create a password';
  @override
  String get confirmPassword => 'Confirm Password';
  @override
  String get confirmPasswordHint => 'Confirm your password';
  @override
  String get pleaseConfirmPassword => 'Please confirm your password';
  @override
  String get passwordsDoNotMatch => 'Passwords do not match';
  @override
  String get accountAlreadyExists => 'An account with this email already exists.';
  @override
  String get accountCreated => 'Account created successfully! Signing you in...';
  @override
  String get alreadyHaveAccount => 'Already have an account? ';

  @override
  String get transactions => 'Transactions';
  @override
  String get all => 'All';
  @override
  String get incomeOnly => 'Income Only';
  @override
  String get expensesOnly => 'Expenses Only';
  @override
  String get filterTransactions => 'Filter Transactions';
  @override
  String get allTransactions => 'All Transactions';

  @override
  String get addTransaction => 'Add Transaction';
  @override
  String get expense => 'Expense';
  @override
  String get amount => 'Amount';
  @override
  String get title => 'Title';
  @override
  String get enterTitle => 'Enter title';
  @override
  String get category => 'Category';
  @override
  String get date => 'Date';
  @override
  String get noteOptional => 'Note (Optional)';
  @override
  String get addNote => 'Add a note...';

  @override
  String get analytics => 'Analytics';
  @override
  String get yourFinancialInsights => 'Your financial insights';
  @override
  String get week => 'Week';
  @override
  String get month => 'Month';
  @override
  String get year => 'Year';
  @override
  String get spendingOverview => 'Spending Overview';
  @override
  String get byCategory => 'By Category';
  @override
  String get incomeVsExpenses => 'Income vs Expenses';
  @override
  String netSavings(String amount) => 'Net Savings: $amount';
  @override
  String get noDataAvailable => 'No data available';
  @override
  String get monday => 'Mon';
  @override
  String get tuesday => 'Tue';
  @override
  String get wednesday => 'Wed';
  @override
  String get thursday => 'Thu';
  @override
  String get friday => 'Fri';
  @override
  String get saturday => 'Sat';
  @override
  String get sunday => 'Sun';

  @override
  String get settings => 'Settings';
  @override
  String get account => 'Account';
  @override
  String get profile => 'Profile';
  @override
  String get editYourProfile => 'Edit your profile';
  @override
  String get security => 'Security';
  @override
  String get changePassword => 'Change password';
  @override
  String get notifications => 'Notifications';
  @override
  String get comingSoon => 'Coming soon';
  @override
  String get preferences => 'Preferences';
  @override
  String get language => 'Language';
  @override
  String get english => 'English';
  @override
  String get arabic => 'Arabic';
  @override
  String get data => 'Data';
  @override
  String get exportData => 'Export Data';
  @override
  String get exportFailed => 'Failed to export data. Please try again.';
  @override
  String get downloadCsv => 'Download CSV';
  @override
  String get backup => 'Backup';
  @override
  String get cloudBackup => 'Cloud backup';
  @override
  String get restore => 'Restore';
  @override
  String get restoreFromBackup => 'Restore from backup';
  @override
  String get about => 'About';
  @override
  String get aboutDinari => 'About Dinari';
  @override
  String get version => 'Version 1.0.0';
  @override
  String get rateApp => 'Rate App';
  @override
  String get leaveReview => 'Leave a review';
  @override
  String get helpSupport => 'Help & Support';
  @override
  String get getHelp => 'Get help';
  @override
  String get signOut => 'Sign Out';
  @override
  String get currency => 'Currency';
  @override
  String get selectCurrency => 'Select Currency';
  @override
  String get darkMode => 'Dark Mode';
  @override
  String get on => 'On';
  @override
  String get off => 'Off';

  @override
  String get editProfile => 'Edit Profile';
  @override
  String get profileUpdated => 'Profile updated successfully';
  @override
  String get failedToUpdateProfile => 'Failed to update profile';
  @override
  String get saveChanges => 'Save Changes';

  @override
  String get securityTitle => 'Security';
  @override
  String get changePasswordTitle => 'Change Password';
  @override
  String get updatePasswordRegularly => 'Update your password regularly to keep your account secure';
  @override
  String get currentPassword => 'Current Password';
  @override
  String get enterCurrentPassword => 'Enter current password';
  @override
  String get currentPasswordRequired => 'Current password is required';
  @override
  String get newPassword => 'New Password';
  @override
  String get enterNewPassword => 'Enter new password';
  @override
  String get newPasswordRequired => 'New password is required';
  @override
  String get confirmNewPassword => 'Confirm New Password';
  @override
  String get confirmNewPasswordHint => 'Confirm new password';
  @override
  String get pleaseConfirmNewPassword => 'Please confirm your password';
  @override
  String get updatePassword => 'Update Password';
  @override
  String get passwordUpdated => 'Password updated successfully';
  @override
  String get currentPasswordIncorrect => 'Current password is incorrect';
  @override
  String get failedToUpdatePassword => 'Failed to update password. Please try again.';

  @override
  String get notificationsTitle => 'Notifications';
  @override
  String get comingSoonTitle => 'Coming Soon';
  @override
  String get notificationsDescription => 'Push notifications for transaction alerts, budget reminders, and account updates are on the way.';
  @override
  String get stayTuned => 'Stay tuned!';

  @override
  String get categorySalary => 'Salary';
  @override
  String get categoryBonuses => 'Bonuses';
  @override
  String get categoryFreelance => 'Freelance';
  @override
  String get categoryBusinessProfits => 'Business Profits';
  @override
  String get categoryInvestmentIncome => 'Investment Income';
  @override
  String get categoryBenefits => 'Benefits';
  @override
  String get categoryGovernmentAssistance => 'Government Assistance';
  @override
  String get categoryOtherIncome => 'Other Income';
  @override
  String get categoryHousing => 'Housing';
  @override
  String get categoryTelecom => 'Telecom';
  @override
  String get categoryTransportation => 'Transportation';
  @override
  String get categoryFood => 'Food';
  @override
  String get categoryGroceries => 'Groceries';
  @override
  String get categoryHealthWellness => 'Health & Wellness';
  @override
  String get categoryInsurance => 'Insurance';
  @override
  String get categoryDebtPayments => 'Debt Payments';
  @override
  String get categoryPersonalLifestyle => 'Personal & Lifestyle';
  @override
  String get categoryEntertainment => 'Entertainment';
  @override
  String get categoryFamilyDependents => 'Family & Dependents';
  @override
  String get categorySavingsInvestments => 'Savings & Investments';
  @override
  String get categoryGiftsDonations => 'Gifts & Donations';
  @override
  String get categoryMiscellaneous => 'Miscellaneous';

  @override
  String get january => 'Jan';
  @override
  String get february => 'Feb';
  @override
  String get march => 'Mar';
  @override
  String get april => 'Apr';
  @override
  String get may => 'May';
  @override
  String get june => 'Jun';
  @override
  String get july => 'Jul';
  @override
  String get august => 'Aug';
  @override
  String get september => 'Sep';
  @override
  String get october => 'Oct';
  @override
  String get november => 'Nov';
  @override
  String get december => 'Dec';

  @override
  String get thisMonth => 'This Month';
  @override
  String get lastMonth => 'Last Month';
  @override
  String get spendingSummary => 'Spending Summary';
  @override
  String get topCategories => 'Top Categories';
  @override
  String get noSpendingYet => 'No spending yet';
  @override
  String get savingsRate => 'Savings Rate';
  @override
  String get monthlyTrend => 'Monthly Trend';
  @override
  String get thisWeek => 'This Week';
  @override
  String get quickOverview => 'Quick Overview';
  @override
  String get totalThisMonth => 'Total This Month';
  @override
  String get totalLastMonth => 'Total Last Month';
  @override
  String get comparedToLastMonth => 'Compared to last month';
  @override
  String get noIncomeYet => 'No income yet';
}
