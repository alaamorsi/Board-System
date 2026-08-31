// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/settings_cubit.dart';
import '../../../products/presentation/cubit/products_cubit.dart';
import '../../../orders/presentation/cubit/orders_cubit.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/core.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: ResponsivePadding.all(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.settings,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 24),

          BlocBuilder<SettingsCubit, SettingsState>(
            builder: (context, state) {
              return Column(
                children: [
                  // ── Language Card ──
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.language),
                              const SizedBox(width: 8),
                              Text(
                                t.languageSection,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          Column(
                            children: [
                              ListTile(
                                title: const Text('English (LTR)'),
                                leading: Radio<String>(
                                  value: 'en',
                                  groupValue: state.locale.languageCode,
                                  onChanged: (value) {
                                    if (value != null) {
                                      context.read<SettingsCubit>().changeLanguage(value);
                                    }
                                  },
                                ),
                                onTap: () => context.read<SettingsCubit>().changeLanguage('en'),
                              ),
                              ListTile(
                                title: const Text('العربية (RTL)'),
                                leading: Radio<String>(
                                  value: 'ar',
                                  groupValue: state.locale.languageCode,
                                  onChanged: (value) {
                                    if (value != null) {
                                      context.read<SettingsCubit>().changeLanguage(value);
                                    }
                                  },
                                ),
                                onTap: () => context.read<SettingsCubit>().changeLanguage('ar'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Theme Card (Full-width Vertical Options for complete words) ──
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.brightness_6),
                              const SizedBox(width: 8),
                              Text(
                                t.themeModeLabel,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          Column(
                            children: [
                              ListTile(
                                leading: const Icon(Icons.light_mode),
                                title: Text(t.lightTheme),
                                trailing: Radio<ThemeMode>(
                                  value: ThemeMode.light,
                                  groupValue: state.themeMode,
                                  onChanged: (val) {
                                    if (val != null) {
                                      context.read<SettingsCubit>().changeTheme(val);
                                    }
                                  },
                                ),
                                onTap: () => context.read<SettingsCubit>().changeTheme(ThemeMode.light),
                              ),
                              ListTile(
                                leading: const Icon(Icons.dark_mode),
                                title: Text(t.darkTheme),
                                trailing: Radio<ThemeMode>(
                                  value: ThemeMode.dark,
                                  groupValue: state.themeMode,
                                  onChanged: (val) {
                                    if (val != null) {
                                      context.read<SettingsCubit>().changeTheme(val);
                                    }
                                  },
                                ),
                                onTap: () => context.read<SettingsCubit>().changeTheme(ThemeMode.dark),
                              ),
                              ListTile(
                                leading: const Icon(Icons.settings_suggest),
                                title: Text(t.systemTheme),
                                trailing: Radio<ThemeMode>(
                                  value: ThemeMode.system,
                                  groupValue: state.themeMode,
                                  onChanged: (val) {
                                    if (val != null) {
                                      context.read<SettingsCubit>().changeTheme(val);
                                    }
                                  },
                                ),
                                onTap: () => context.read<SettingsCubit>().changeTheme(ThemeMode.system),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Currency Card ──
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.attach_money),
                              const SizedBox(width: 8),
                              Text(
                                t.currencyLabel,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          DropdownButtonFormField<String>(
                            initialValue: WorldCurrencies.all.any((c) => c.code == state.currencyCode)
                                ? state.currencyCode
                                : 'EGP',
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              prefixIcon: const Icon(Icons.monetization_on),
                            ),
                            items: WorldCurrencies.all.map((currency) {
                              return DropdownMenuItem<String>(
                                value: currency.code,
                                child: Text(currency.displayName),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) {
                                context.read<SettingsCubit>().changeCurrency(val);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Low Stock Threshold Card with Save Button & Steppers ──
                  _LowStockCard(initialThreshold: state.lowStockThreshold),

                  const SizedBox(height: 16),

                  // ── Data Management Card ──
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.storage, color: AppColors.error),
                              const SizedBox(width: 8),
                              Text(
                                t.dataManagement,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      color: AppColors.error,
                                    ),
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  t.clearAllDataConfirm,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ),
                              const SizedBox(width: 16),
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.error,
                                  side: const BorderSide(color: AppColors.error),
                                ),
                                icon: const Icon(Icons.delete_forever),
                                label: Text(t.clearAllData),
                                onPressed: () => _confirmClearData(context, t),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  void _confirmClearData(BuildContext context, AppLocalizations t) {
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(t.clearAllData),
        content: Text(t.clearAllDataConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(t.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () async {
              Navigator.pop(dialogCtx);
              await context.read<SettingsCubit>().clearAllData();
              if (context.mounted) {
                context.read<ProductsCubit>().loadData();
                context.read<OrdersCubit>().refresh();
                showTopNotification(
                  context,
                  message: t.clearAllDataSuccess,
                  type: NotificationType.success,
                );
              }
            },
            child: Text(t.clearAllData),
          ),
        ],
      ),
    );
  }
}

class _LowStockCard extends StatefulWidget {
  final int initialThreshold;
  const _LowStockCard({required this.initialThreshold});

  @override
  State<_LowStockCard> createState() => _LowStockCardState();
}

class _LowStockCardState extends State<_LowStockCard> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialThreshold.toString());
  }

  @override
  void didUpdateWidget(covariant _LowStockCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialThreshold != widget.initialThreshold) {
      _controller.text = widget.initialThreshold.toString();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber_rounded, color: AppColors.warning),
                const SizedBox(width: 8),
                Text(
                  t.lowStockThresholdLabel,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              t.lowStockThresholdHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const Divider(height: 24),
            Row(
              children: [
                IconButton.outlined(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    final val = (int.tryParse(_controller.text) ?? 5) - 1;
                    if (val >= 0) {
                      _controller.text = val.toString();
                    }
                  },
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 80,
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.outlined(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    final val = (int.tryParse(_controller.text) ?? 5) + 1;
                    _controller.text = val.toString();
                  },
                ),
                const Spacer(),
                FilledButton.icon(
                  icon: const Icon(Icons.save),
                  label: Text(t.save),
                  onPressed: () {
                    final threshold = int.tryParse(_controller.text);
                    if (threshold != null && threshold >= 0) {
                      context.read<SettingsCubit>().changeLowStockThreshold(threshold);
                      context.read<ProductsCubit>().loadData();
                      showTopNotification(
                        context,
                        message: '${t.lowStockThresholdLabel}: $threshold',
                        type: NotificationType.success,
                      );
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
