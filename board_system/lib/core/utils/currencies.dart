class CurrencyInfo {
  final String code;
  final String name;
  final String symbol;

  const CurrencyInfo({
    required this.code,
    required this.name,
    required this.symbol,
  });

  String get displayName => '$code — $name ($symbol)';
}

class WorldCurrencies {
  WorldCurrencies._();

  static const List<CurrencyInfo> all = [
    CurrencyInfo(code: 'EGP', name: 'Egyptian Pound', symbol: 'ج.م'),
    CurrencyInfo(code: 'USD', name: 'US Dollar', symbol: '\$'),
    CurrencyInfo(code: 'EUR', name: 'Euro', symbol: '€'),
    CurrencyInfo(code: 'SAR', name: 'Saudi Riyal', symbol: 'ر.س'),
    CurrencyInfo(code: 'AED', name: 'UAE Dirham', symbol: 'د.إ'),
    CurrencyInfo(code: 'KWD', name: 'Kuwaiti Dinar', symbol: 'د.ك'),
    CurrencyInfo(code: 'QAR', name: 'Qatari Riyal', symbol: 'ر.ق'),
    CurrencyInfo(code: 'BHD', name: 'Bahraini Dinar', symbol: 'د.ب'),
    CurrencyInfo(code: 'OMR', name: 'Omani Rial', symbol: 'ر.ع.'),
    CurrencyInfo(code: 'JOD', name: 'Jordanian Dinar', symbol: 'د.ا'),
    CurrencyInfo(code: 'IQD', name: 'Iraqi Dinar', symbol: 'ع.د'),
    CurrencyInfo(code: 'LBP', name: 'Lebanese Pound', symbol: 'ل.ل'),
    CurrencyInfo(code: 'LYD', name: 'Libyan Dinar', symbol: 'د.ل'),
    CurrencyInfo(code: 'MAD', name: 'Moroccan Dirham', symbol: 'د.م.'),
    CurrencyInfo(code: 'TND', name: 'Tunisian Dinar', symbol: 'د.ت'),
    CurrencyInfo(code: 'DZD', name: 'Algerian Dinar', symbol: 'د.ج'),
    CurrencyInfo(code: 'SDG', name: 'Sudanese Pound', symbol: 'ج.س.'),
    CurrencyInfo(code: 'SYP', name: 'Syrian Pound', symbol: 'ل.س'),
    CurrencyInfo(code: 'YER', name: 'Yemeni Rial', symbol: 'ر.ي'),
    CurrencyInfo(code: 'GBP', name: 'British Pound', symbol: '£'),
    CurrencyInfo(code: 'CAD', name: 'Canadian Dollar', symbol: 'C\$'),
    CurrencyInfo(code: 'AUD', name: 'Australian Dollar', symbol: 'A\$'),
    CurrencyInfo(code: 'CHF', name: 'Swiss Franc', symbol: 'CHF'),
    CurrencyInfo(code: 'JPY', name: 'Japanese Yen', symbol: '¥'),
    CurrencyInfo(code: 'CNY', name: 'Chinese Yuan', symbol: '¥'),
    CurrencyInfo(code: 'INR', name: 'Indian Rupee', symbol: '₹'),
    CurrencyInfo(code: 'BRL', name: 'Brazilian Real', symbol: 'R\$'),
    CurrencyInfo(code: 'TRY', name: 'Turkish Lira', symbol: '₺'),
    CurrencyInfo(code: 'RUB', name: 'Russian Ruble', symbol: '₽'),
    CurrencyInfo(code: 'ZAR', name: 'South African Rand', symbol: 'R'),
    CurrencyInfo(code: 'MXN', name: 'Mexican Peso', symbol: '\$'),
    CurrencyInfo(code: 'KRW', name: 'South Korean Won', symbol: '₩'),
    CurrencyInfo(code: 'SGD', name: 'Singapore Dollar', symbol: 'S\$'),
    CurrencyInfo(code: 'NZD', name: 'New Zealand Dollar', symbol: 'NZ\$'),
    CurrencyInfo(code: 'SEK', name: 'Swedish Krona', symbol: 'kr'),
    CurrencyInfo(code: 'NOK', name: 'Norwegian Krone', symbol: 'kr'),
    CurrencyInfo(code: 'DKK', name: 'Danish Krone', symbol: 'kr'),
    CurrencyInfo(code: 'PLN', name: 'Polish Zloty', symbol: 'zł'),
    CurrencyInfo(code: 'THB', name: 'Thai Baht', symbol: '฿'),
    CurrencyInfo(code: 'IDR', name: 'Indonesian Rupiah', symbol: 'Rp'),
    CurrencyInfo(code: 'MYR', name: 'Malaysian Ringgit', symbol: 'RM'),
    CurrencyInfo(code: 'PHP', name: 'Philippine Peso', symbol: '₱'),
    CurrencyInfo(code: 'PKR', name: 'Pakistani Rupee', symbol: 'Rs'),
    CurrencyInfo(code: 'NGN', name: 'Nigerian Naira', symbol: '₦'),
    CurrencyInfo(code: 'KES', name: 'Kenyan Shilling', symbol: 'KSh'),
    CurrencyInfo(code: 'GHS', name: 'Ghanaian Cedi', symbol: 'GH₵'),
  ];

  static CurrencyInfo getByCode(String code) {
    return all.firstWhere(
      (c) => c.code.toUpperCase() == code.toUpperCase(),
      orElse: () => CurrencyInfo(code: code, name: code, symbol: code),
    );
  }
}
