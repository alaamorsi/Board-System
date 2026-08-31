// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Board System';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get products => 'Products';

  @override
  String get orders => 'Orders';

  @override
  String get analytics => 'Analytics';

  @override
  String get settings => 'Settings';

  @override
  String get welcomeBack => 'Welcome Back 👋';

  @override
  String get dashboardSubtitle =>
      'Here\'s what\'s happening with your store today.';

  @override
  String get todaysOrders => 'Today\'s Orders';

  @override
  String get todaysRevenue => 'Today\'s Revenue';

  @override
  String get lowStockItems => 'Low Stock Items';

  @override
  String get totalProducts => 'Total Products';

  @override
  String get recentOrders => 'Recent Orders';

  @override
  String get viewAll => 'View All';

  @override
  String get lowStockAlerts => 'Low Stock Alerts';

  @override
  String get vsYesterday => 'vs yesterday';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get add => 'Add';

  @override
  String get delete => 'Delete';

  @override
  String get editProduct => 'Edit Product';

  @override
  String get deleteProduct => 'Delete Product';

  @override
  String deleteProductConfirm(String productName) {
    return 'Delete \"$productName\"?';
  }

  @override
  String get renameCategory => 'Rename Category';

  @override
  String get deleteCategory => 'Delete Category';

  @override
  String get addCategory => 'Add Category';

  @override
  String get addProduct => 'Add Product';

  @override
  String get category => 'Category';

  @override
  String get product => 'Product';

  @override
  String get newOrder => 'New Order';

  @override
  String get allCategories => 'All Categories';

  @override
  String get searchOrSelectProduct => 'Search or Select Product';

  @override
  String get cartIsEmpty => 'Cart is empty';

  @override
  String get submitOrder => 'Submit Order';

  @override
  String orderHash(String id) {
    return 'Order #$id';
  }

  @override
  String orderItemsTime(int itemsCount, String time) {
    return '$itemsCount items — $time';
  }

  @override
  String timePrice(String time, String price) {
    return '$time — $price EGP';
  }

  @override
  String get noRecentOrders => 'No recent orders.';

  @override
  String get allStockGood => 'All stock levels are good!';

  @override
  String get searchProducts => 'Search products...';

  @override
  String get categoryName => 'Category Name';

  @override
  String get categoryHint => 'e.g., Dairy, Beverages...';

  @override
  String get productNameLabel => 'Product Name';

  @override
  String get productHint => 'e.g., Milk 1L';

  @override
  String get priceEgp => 'Price';

  @override
  String get priceHint => '0.00';

  @override
  String get stockQuantity => 'Stock Quantity';

  @override
  String get stockHint => '0';

  @override
  String deleteCategoryConfirm(String categoryName) {
    return 'Delete \"$categoryName\" and all its products?';
  }

  @override
  String priceWithCurrency(String price, String currency) {
    return '$price $currency';
  }

  @override
  String get noProductsInCategory => 'No products in this category.';

  @override
  String todaysOrdersCount(int count) {
    return 'Today\'s Orders ($count)';
  }

  @override
  String get noOrdersTodayYet => 'No orders today yet.';

  @override
  String get tapNewOrderToCreateOne => 'Tap \"New Order\" to create one.';

  @override
  String get filterCategoryOptional => 'Filter Category (Optional)';

  @override
  String get qtyLabel => 'Qty';

  @override
  String quantityTimesPrice(int quantity, String price) {
    return '$quantity × $price';
  }

  @override
  String itemTotalCalculation(int quantity, String unitPrice, String total) {
    return '$quantity × $unitPrice = $total';
  }

  @override
  String totalWithPrice(String price) {
    return 'Total: $price';
  }

  @override
  String notEnoughStock(int left) {
    return 'Not enough stock! Only $left left.';
  }

  @override
  String productNameWithStock(String name, int stock) {
    return '$name ($stock left)';
  }

  @override
  String orderSubmitted(String price) {
    return 'Order submitted — $price';
  }

  @override
  String itemsLeft(int count) {
    return '$count left';
  }

  @override
  String get last7Days => 'Last 7 Days';

  @override
  String get last30Days => 'Last 30 Days';

  @override
  String get avgDailyRevenue => 'Avg Daily Revenue';

  @override
  String get last30DaysSubtitle => 'Last 30 days';

  @override
  String get dailyRevenueLast7Days => 'Daily Revenue — Last 7 Days';

  @override
  String get dailyRevenueLast30Days => 'Daily Revenue — Last 30 Days';

  @override
  String get topSellingProductsLast30Days =>
      'Top Selling Products — Last 30 Days';

  @override
  String get noSalesDataYet => 'No sales data yet.';

  @override
  String orderCount(int count) {
    return '$count orders';
  }

  @override
  String soldCount(int count) {
    return '$count sold';
  }

  @override
  String get noCategoriesYet =>
      'No categories yet. Add a category first, then add products.';

  @override
  String get noProductsFound => 'No products found.';

  @override
  String stockLabel(int count) {
    return 'Stock: $count';
  }

  @override
  String get productDescription => 'Description (Optional)';

  @override
  String get productDescriptionHint => 'e.g., Full-fat milk, 1 litre carton';

  @override
  String get nameRequired => 'Product name is required.';

  @override
  String get priceRequired => 'Price must be greater than zero.';

  @override
  String get deleteOrderConfirm => 'Delete this order? Stock will be restored.';

  @override
  String get allOrdersTab => 'All Orders';

  @override
  String get todayTab => 'Today';

  @override
  String get searchOrders => 'Search orders...';

  @override
  String get orderStatus => 'Status';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get languageSection => 'Language';

  @override
  String get themeModeLabel => 'Theme';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';

  @override
  String get systemTheme => 'System';

  @override
  String get currencyLabel => 'Currency';

  @override
  String get lowStockThresholdLabel => 'Low Stock Threshold';

  @override
  String get lowStockThresholdHint =>
      'Items with qty ≤ this are flagged as low stock';

  @override
  String get dataManagement => 'Data Management';

  @override
  String get clearAllData => 'Clear All Data';

  @override
  String get clearAllDataConfirm =>
      'This will permanently delete all products, categories, and orders. This cannot be undone.';

  @override
  String get clearAllDataSuccess => 'All data cleared.';

  @override
  String get show7DaysChart => '7 Days';

  @override
  String get show30DaysChart => '30 Days';

  @override
  String get notifications => 'Notifications';

  @override
  String get noNotifications => 'No notifications yet';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get clearAllNotifications => 'Clear all';

  @override
  String outOfStockTitle(String productName) {
    return '$productName is out of stock';
  }

  @override
  String get outOfStockBody => 'Tap to view the product and restock.';

  @override
  String get clearAllNotificationsConfirm =>
      'Are you sure you want to clear all notifications?';
}
