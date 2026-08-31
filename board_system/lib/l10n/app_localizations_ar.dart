// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'نظام اللوحة';

  @override
  String get dashboard => 'لوحة القيادة';

  @override
  String get products => 'المنتجات';

  @override
  String get orders => 'الطلبات';

  @override
  String get analytics => 'التحليلات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get welcomeBack => 'مرحباً بعودتك 👋';

  @override
  String get dashboardSubtitle => 'إليك ما يحدث في متجرك اليوم.';

  @override
  String get todaysOrders => 'طلبات اليوم';

  @override
  String get todaysRevenue => 'إيرادات اليوم';

  @override
  String get lowStockItems => 'عناصر منخفضة المخزون';

  @override
  String get totalProducts => 'إجمالي المنتجات';

  @override
  String get recentOrders => 'الطلبات الحديثة';

  @override
  String get viewAll => 'إظهار الكل';

  @override
  String get lowStockAlerts => 'تنبيهات نقص المخزون';

  @override
  String get vsYesterday => 'مقارنة بالأمس';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get add => 'إضافة';

  @override
  String get delete => 'حذف';

  @override
  String get editProduct => 'تعديل المنتج';

  @override
  String get deleteProduct => 'حذف المنتج';

  @override
  String deleteProductConfirm(String productName) {
    return 'حذف \"$productName\"؟';
  }

  @override
  String get renameCategory => 'إعادة تسمية الفئة';

  @override
  String get deleteCategory => 'حذف الفئة';

  @override
  String get addCategory => 'إضافة فئة';

  @override
  String get addProduct => 'إضافة منتج';

  @override
  String get category => 'الفئة';

  @override
  String get product => 'المنتج';

  @override
  String get newOrder => 'طلب جديد';

  @override
  String get allCategories => 'جميع الفئات';

  @override
  String get searchOrSelectProduct => 'بحث أو اختيار منتج';

  @override
  String get cartIsEmpty => 'عربة التسوق فارغة';

  @override
  String get submitOrder => 'تأكيد الطلب';

  @override
  String orderHash(String id) {
    return 'طلب #$id';
  }

  @override
  String orderItemsTime(int itemsCount, String time) {
    return '$itemsCount عناصر — $time';
  }

  @override
  String timePrice(String time, String price) {
    return '$time — $price';
  }

  @override
  String get noRecentOrders => 'لا توجد طلبات حديثة.';

  @override
  String get allStockGood => 'جميع مستويات المخزون جيدة!';

  @override
  String get searchProducts => 'البحث عن المنتجات...';

  @override
  String get categoryName => 'اسم الفئة';

  @override
  String get categoryHint => 'مثال: ألبان، مشروبات...';

  @override
  String get productNameLabel => 'اسم المنتج';

  @override
  String get productHint => 'مثال: حليب 1 لتر';

  @override
  String get priceEgp => 'السعر';

  @override
  String get priceHint => '0.00';

  @override
  String get stockQuantity => 'كمية المخزون';

  @override
  String get stockHint => '0';

  @override
  String deleteCategoryConfirm(String categoryName) {
    return 'حذف \"$categoryName\" وجميع منتجاتها؟';
  }

  @override
  String priceWithCurrency(String price, String currency) {
    return '$price $currency';
  }

  @override
  String get noProductsInCategory => 'لا توجد منتجات في هذه الفئة.';

  @override
  String todaysOrdersCount(int count) {
    return 'طلبات اليوم ($count)';
  }

  @override
  String get noOrdersTodayYet => 'لا توجد طلبات اليوم حتى الآن.';

  @override
  String get tapNewOrderToCreateOne => 'اضغط على \"طلب جديد\" لإنشاء واحد.';

  @override
  String get filterCategoryOptional => 'تصفية الفئة (اختياري)';

  @override
  String get qtyLabel => 'الكمية';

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
    return 'الإجمالي: $price';
  }

  @override
  String notEnoughStock(int left) {
    return 'المخزون غير كافٍ! متبقي $left فقط.';
  }

  @override
  String productNameWithStock(String name, int stock) {
    return '$name (متبقي $stock)';
  }

  @override
  String orderSubmitted(String price) {
    return 'تم تأكيد الطلب — $price';
  }

  @override
  String itemsLeft(int count) {
    return 'متبقي $count';
  }

  @override
  String get last7Days => 'آخر 7 أيام';

  @override
  String get last30Days => 'آخر 30 يومًا';

  @override
  String get avgDailyRevenue => 'متوسط الإيرادات اليومية';

  @override
  String get last30DaysSubtitle => 'آخر 30 يوم';

  @override
  String get dailyRevenueLast7Days => 'الإيرادات اليومية — آخر 7 أيام';

  @override
  String get dailyRevenueLast30Days => 'الإيرادات اليومية — آخر 30 يوم';

  @override
  String get topSellingProductsLast30Days =>
      'المنتجات الأكثر مبيعاً — آخر 30 يوم';

  @override
  String get noSalesDataYet => 'لا توجد بيانات مبيعات حتى الآن.';

  @override
  String orderCount(int count) {
    return '$count طلبات';
  }

  @override
  String soldCount(int count) {
    return 'تم بيع $count';
  }

  @override
  String get noCategoriesYet =>
      'لا توجد فئات بعد. أضف فئة أولاً، ثم أضف منتجات.';

  @override
  String get noProductsFound => 'لم يتم العثور على منتجات.';

  @override
  String stockLabel(int count) {
    return 'المخزون: $count';
  }

  @override
  String get productDescription => 'الوصف (اختياري)';

  @override
  String get productDescriptionHint => 'مثال: حليب كامل الدسم، كرتون 1 لتر';

  @override
  String get nameRequired => 'اسم المنتج مطلوب.';

  @override
  String get priceRequired => 'يجب أن يكون السعر أكبر من الصفر.';

  @override
  String get deleteOrderConfirm => 'حذف هذا الطلب؟ سيتم استعادة المخزون.';

  @override
  String get allOrdersTab => 'جميع الطلبات';

  @override
  String get todayTab => 'اليوم';

  @override
  String get searchOrders => 'البحث في الطلبات...';

  @override
  String get orderStatus => 'الحالة';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get statusCompleted => 'مكتمل';

  @override
  String get statusCancelled => 'ملغى';

  @override
  String get languageSection => 'اللغة';

  @override
  String get themeModeLabel => 'المظهر';

  @override
  String get lightTheme => 'فاتح';

  @override
  String get darkTheme => 'داكن';

  @override
  String get systemTheme => 'تلقائي';

  @override
  String get currencyLabel => 'العملة';

  @override
  String get lowStockThresholdLabel => 'حد المخزون المنخفض';

  @override
  String get lowStockThresholdHint =>
      'العناصر التي تساوي هذه الكمية أو أقل تُعتبر منخفضة';

  @override
  String get dataManagement => 'إدارة البيانات';

  @override
  String get clearAllData => 'مسح جميع البيانات';

  @override
  String get clearAllDataConfirm =>
      'سيؤدي هذا إلى حذف جميع المنتجات والفئات والطلبات نهائياً. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get clearAllDataSuccess => 'تم مسح جميع البيانات.';

  @override
  String get show7DaysChart => '7 أيام';

  @override
  String get show30DaysChart => '30 يوم';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get noNotifications => 'لا توجد إشعارات بعد';

  @override
  String get markAllRead => 'تحديد الكل كمقروء';

  @override
  String get clearAllNotifications => 'مسح الكل';

  @override
  String outOfStockTitle(String productName) {
    return '$productName نفد من المخزون';
  }

  @override
  String get outOfStockBody => 'اضغط لعرض المنتج وإعادة التخزين.';

  @override
  String get clearAllNotificationsConfirm =>
      'هل أنت تأكد من أنك تريد مسح جميع الإشعارات؟';
}
