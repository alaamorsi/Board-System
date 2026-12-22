# Board System 📊

A modern, high-performance, cross-platform management dashboard built with **Flutter** for inventory tracking, order management, and real-time business analytics.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)
![Architecture](https://img.shields.io/badge/Architecture-Clean%20%2F%20Feature--Driven-blue)
![State Management](https://img.shields.io/badge/State-BLoC%20%2F%20Cubit-purple)
![Database](https://img.shields.io/badge/Database-Hive%20NoSQL-orange)
![Localization](https://img.shields.io/badge/Language-English%20%7C%20Arabic%20(RTL)-green)

---

## 📸 Screenshots

![Dashboard with today's orders, revenue and low-stock alerts](docs/screenshots/dashboard.png)

| Analytics | Products in Arabic |
| :-- | :-- |
| ![Daily revenue chart and sales totals](docs/screenshots/analytics.png) | ![Product list in the right-to-left Arabic layout](docs/screenshots/products-arabic.png) |

*Shown with sample data.*

---

## 🌟 Key Features

- 📈 **Business Analytics**: Track daily, 7-day, and 30-day revenue metrics with dynamic bar charts and top-selling product breakdowns.
- 📦 **Inventory Management**: Complete CRUD operations for categories and products with configurable low-stock alerts, description fields, and price validation.
- 🛒 **Order Tracking System**: Create orders, filter by today/all time, search by ID or items, change order status (**Pending**, **Completed**, **Cancelled**), and restore stock automatically upon order deletion.
- 🌗 **Customizable Preferences**: Toggle between Light, Dark, or System theme modes, select multi-currency formatting (EGP, USD, EUR), and set custom low-stock thresholds.
- 🌐 **Full Localization (LTR / RTL)**: Complete English and Arabic localization out of the box with seamless layout adjustments.
- 🖥️ **Cross-Platform Responsive Layout**: Adaptive UI scaling seamlessly across Mobile (Android/iOS) and Desktop (Windows, macOS, Linux).

---

## 🛠️ Tech Stack & Libraries

- **Framework**: [Flutter](https://flutter.dev) (Dart)
- **State Management**: `flutter_bloc` / Cubit
- **Local Persistence**: `hive` & `hive_flutter` (Fast NoSQL database)
- **Desktop Support**: `window_manager` & `path_provider`
- **ID Generation**: `uuid`
- **Localization**: `flutter_localizations` & `intl`

---

## 📂 Architecture & Folder Structure

```
lib/
├── core/
│   ├── responsive/     # Breakpoints, Adaptive Layouts, SizeConfig
│   ├── storage/        # Hive initialization & Box management
│   ├── theme/          # AppColors & AppTheme (Light & Dark)
│   └── widgets/        # Shared notifications, grids, scrollbars
├── features/
│   ├── analytics/      # Daily revenue charts & top product metrics
│   ├── dashboard/      # Main overview cards & adaptive navigation shell
│   ├── orders/         # Order creation dialog, status tracking & history
│   ├── products/       # Category & Product management screens
│   └── settings/       # Theme, Language, Currency & Data Management
└── l10n/               # English & Arabic ARB localization files
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (v3.10+)
- Dart SDK (v3.0+)

### Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/alaamorsi/Board-System.git
   cd Board-System/board_system
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Generate localization files** (if needed):
   ```bash
   flutter gen-l10n
   ```

4. **Run the application**:
   ```bash
   # Desktop
   flutter run -d windows
   
   # Mobile
   flutter run
   ```

---

## 🤝 Author

Developed by **Alaa Morsy**