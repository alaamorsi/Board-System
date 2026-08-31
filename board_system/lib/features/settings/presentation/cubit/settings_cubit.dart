import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/storage/hive_service.dart';

class SettingsState {
  final Locale locale;
  final ThemeMode themeMode;
  final String currencyCode;
  final int lowStockThreshold;

  const SettingsState({
    required this.locale,
    this.themeMode = ThemeMode.dark,
    this.currencyCode = 'EGP',
    this.lowStockThreshold = 5,
  });

  SettingsState copyWith({
    Locale? locale,
    ThemeMode? themeMode,
    String? currencyCode,
    int? lowStockThreshold,
  }) {
    return SettingsState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
      currencyCode: currencyCode ?? this.currencyCode,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
    );
  }
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit()
      : super(const SettingsState(locale: Locale('en'))) {
    _loadSettings();
  }

  void _loadSettings() {
    final languageCode =
        HiveService.settingsBox.get('language_code', defaultValue: 'en')!;
    final themeModeIndex =
        int.tryParse(HiveService.settingsBox.get('theme_mode', defaultValue: '1') ?? '1') ?? 1;
    final currencyCode =
        HiveService.settingsBox.get('currency_code', defaultValue: 'EGP') ?? 'EGP';
    final lowStockThreshold =
        int.tryParse(HiveService.settingsBox.get('low_stock_threshold', defaultValue: '5') ?? '5') ?? 5;

    emit(state.copyWith(
      locale: Locale(languageCode),
      themeMode: ThemeMode.values[themeModeIndex.clamp(0, 2)],
      currencyCode: currencyCode,
      lowStockThreshold: lowStockThreshold,
    ));
  }

  void changeLanguage(String languageCode) {
    HiveService.settingsBox.put('language_code', languageCode);
    emit(state.copyWith(locale: Locale(languageCode)));
  }

  void changeTheme(ThemeMode mode) {
    HiveService.settingsBox.put('theme_mode', mode.index.toString());
    emit(state.copyWith(themeMode: mode));
  }

  void changeCurrency(String currencyCode) {
    HiveService.settingsBox.put('currency_code', currencyCode);
    emit(state.copyWith(currencyCode: currencyCode));
  }

  void changeLowStockThreshold(int threshold) {
    HiveService.settingsBox.put('low_stock_threshold', threshold.toString());
    emit(state.copyWith(lowStockThreshold: threshold));
  }

  Future<void> clearAllData() async {
    await HiveService.categoriesBox.clear();
    await HiveService.productsBox.clear();
    await HiveService.ordersBox.clear();
    // Settings are intentionally preserved
  }
}
