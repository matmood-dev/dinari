# Dinari - Personal Finance Tracker

[![Live Demo](https://img.shields.io/badge/Live%20Demo-netlify-brightgreen)](https://mattfinance.netlify.app/)

A modern, feature-rich personal finance app built with Flutter and Supabase. Track your income and expenses, visualize spending patterns, and manage your finances across multiple currencies — all with a beautiful dark/light theme and full Arabic RTL support.

---

## Live App

**[https://mattfinance.netlify.app/](https://mattfinance.netlify.app/)**

---

## Screenshots

| Dashboard | Transactions | Analytics | Settings |
|-----------|-------------|-----------|----------|
| ![Dashboard](screenshots/dashboard.png) | ![Transactions](screenshots/transactions.png) | ![Analytics](screenshots/analytics.png) | ![Settings](screenshots/settings.png) |

| Add Transaction | Dark Mode | Arabic RTL | Auth |
|-----------------|-----------|------------|------|
| ![Add Transaction](screenshots/add_transaction.png) | ![Arabic RTL](screenshots/arabic_rtl.png) | ![Auth](screenshots/auth.png) |

---

## Features

### Core Functionality
- **Transaction Management** — Add, edit, and delete income/expense transactions with categories, notes, and dates
- **22 Categories** — 8 income categories (Salary, Freelance, Business Profits, etc.) and 14 expense categories (Housing, Food, Transportation, etc.)
- **Real-time Dashboard** — Balance card, income/expense summaries, top spending categories with progress bars, and recent transactions
- **Analytics** — Bar charts, category breakdowns, income vs expenses comparison with net savings
- **Transaction Filtering** — Filter by month and year with chip selectors

### Multi-Currency Support
- **4 Currencies** — BHD (Bahraini Dinar), SAR (Saudi Riyal), USD (US Dollar), EUR (Euro)
- **Cross-device Sync** — Currency preference synced via Supabase

### Localization
- **English & Arabic** — Full translation with 200+ localized strings
- **RTL Support** — Complete right-to-left layout for Arabic
- **Language Sync** — Language preference synced via Supabase

### Data Management
- **CSV Export** — Export all transactions as a CSV file
- **Cloud Backup** — Backup all data to Supabase cloud
- **Restore** — Restore transactions from a previous backup

### Theming
- **Dark & Light Mode** — Toggle between themes
- **Theme Sync** — Theme preference synced across devices via Supabase

### Authentication
- **Email & Password Auth** — Secure sign-up and sign-in via Supabase Auth
- **Profile Management** — Edit name and email
- **Password Change** — Update password from security settings

### UI/UX
- **Floating Pill Navigation** — Glass-effect bottom navigation bar with blurred background
- **Swipe to Delete** — Swipe transactions left to reveal delete action with confirmation dialog
- **Pull to Refresh** — Refresh dashboard data by swiping down
- **Empty States** — Beautiful empty state illustrations when no data exists
- **Material 3 Design** — Modern, consistent design language

---

## Tech Stack

| Layer | Technology |
|-------|------------|
| **Framework** | Flutter 3.x |
| **Language** | Dart |
| **State Management** | Provider |
| **Backend** | Supabase (Auth, Database, Realtime) |
| **Database** | PostgreSQL (via Supabase) |
| **Environment** | flutter_dotenv |
| **Sharing** | share_plus |
| **Storage** | path_provider |
| **Localization** | flutter_localizations + custom AppLocalizations |

---

## Getting Started

### Prerequisites
- Flutter SDK 3.x or higher
- Dart SDK 3.x or higher
- A [Supabase](https://supabase.com/) account and project

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/matmood-dev/dinari.git
   cd dinari
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up environment variables**

   Create a `.env` file in the project root:
   ```env
   SUPABASE_URL=your_supabase_url
   SUPABASE_ANON_KEY=your_supabase_anon_key
   ```

4. **Set up the database**

   Run the SQL in `supabase_schema.sql` in your Supabase SQL Editor to create the required tables and policies.

5. **Run the app**
   ```bash
   flutter run
   ```

---

## Project Structure

```
lib/
├── main.dart                    # App entry point, providers, HomeScreen
├── l10n/
│   ├── app_localizations.dart   # Abstract localization class + delegate
│   ├── app_en.dart              # English translations
│   └── app_ar.dart              # Arabic translations
├── theme/
│   ├── app_theme.dart           # Colors, dark/light ThemeData, AppTheme helpers
│   └── theme_provider.dart      # ThemeProvider (syncs to Supabase)
├── providers/
│   ├── currency_provider.dart   # CurrencyProvider (syncs to Supabase)
│   ├── locale_provider.dart     # LocaleProvider (syncs to Supabase)
│   └── transaction_provider.dart # TransactionProvider (CRUD + computed totals)
├── models/
│   └── transaction.dart         # Transaction model, categories, enums
├── services/
│   ├── auth_service.dart        # Supabase Auth wrapper
│   ├── transaction_service.dart # Supabase transaction CRUD
│   └── backup_service.dart      # CSV export, cloud backup, restore
├── screens/
│   ├── auth_wrapper.dart        # Session routing
│   ├── login_screen.dart        # Email/password login
│   ├── register_screen.dart     # Registration form
│   ├── dashboard_screen.dart    # Main dashboard with balance, stats, categories
│   ├── transactions_screen.dart # Transaction list with filters
│   ├── analytics_screen.dart    # Charts and financial insights
│   ├── add_transaction_screen.dart # Bottom sheet form for new transactions
│   ├── settings_screen.dart     # App settings
│   ├── profile_screen.dart      # Edit profile
│   ├── security_screen.dart     # Change password
│   └── notifications_screen.dart # Coming soon placeholder
└── widgets/
    ├── floating_nav_bar.dart    # Glass-effect pill navigation bar
    ├── summary_card.dart        # Income/expense summary card
    └── transaction_tile.dart    # Transaction list item with swipe-to-delete
```

---

## Database Schema

### `profiles` table
| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key (references auth.users) |
| full_name | text | User's full name |
| currency | text | Selected currency code (default: BHD) |
| theme_mode | text | Theme preference (dark/light) |
| language | text | Language preference (en/ar) |

### `transactions` table
| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| user_id | uuid | References auth.users |
| title | text | Transaction title |
| amount | numeric | Transaction amount |
| type | text | 'income' or 'expense' |
| category | text | Category key |
| date | timestamptz | Transaction date |
| note | text | Optional note |

### `backups` table
| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| user_id | uuid | References auth.users (unique) |
| data | jsonb | All transactions as JSON |
| created_at | timestamptz | Backup creation time |
| updated_at | timestamptz | Last update time |

---

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
