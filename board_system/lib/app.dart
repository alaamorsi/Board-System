import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/core.dart';
import 'features/dashboard/presentation/cubit/navigation_cubit.dart';
import 'features/products/presentation/cubit/products_cubit.dart';
import 'features/orders/presentation/cubit/orders_cubit.dart';
import 'features/dashboard/presentation/screens/dashboard_screen.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';
import 'features/notifications/presentation/cubit/notifications_cubit.dart';
import 'l10n/app_localizations.dart';

/// Root application widget.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final productsCubit = ProductsCubit();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NavigationCubit()),
        BlocProvider(create: (_) => productsCubit),
        BlocProvider(create: (_) => OrdersCubit(productsCubit)),
        BlocProvider(create: (_) => SettingsCubit()),
        BlocProvider(create: (_) => NotificationsCubit()),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settingsState) {
          return MaterialApp(
            title: 'Board System',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: settingsState.themeMode,
            locale: settingsState.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) {
              SizeConfig.init(context);
              return child!;
            },
            home: const DashboardScreen(),
          );
        },
      ),
    );
  }
}
