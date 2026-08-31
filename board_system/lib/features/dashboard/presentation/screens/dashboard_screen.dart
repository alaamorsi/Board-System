import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:board_system/core/core.dart';
import '../cubit/navigation_cubit.dart';
import '../cubit/navigation_state.dart';
import '../../../products/presentation/screens/products_screen.dart';
import '../../../orders/presentation/screens/orders_screen.dart';
import '../../../analytics/presentation/screens/analytics_screen.dart';
import '../../../settings/presentation/screens/settings_screen.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_sidebar.dart';
import '../widgets/dashboard_content.dart';
import '../../../../l10n/app_localizations.dart';

/// Main shell page — provides sidebar/drawer navigation
/// and swaps the content area based on [NavigationCubit].
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavPage>(
      builder: (context, currentPage) {
        return Scaffold(
          appBar: AppBar(
            title: Text(_pageTitle(context, currentPage)),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {},
              ),
              const SizedBox(width: 8),
            ],
          ),
          drawer: SizeConfig.isMobile(context)
              ? AppDrawer(currentPage: currentPage)
              : null,
          body: SafeArea(
            top: false,
            child: ResponsiveLayout(
              mobile: _buildContent(currentPage),
              tablet: Row(
                children: [
                  AppSidebar(expanded: false, currentPage: currentPage),
                  Expanded(child: _buildContent(currentPage)),
                ],
              ),
              desktop: Row(
                children: [
                  AppSidebar(expanded: true, currentPage: currentPage),
                  Expanded(child: _buildContent(currentPage)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// Returns the right content widget with animation.
  Widget _buildContent(NavPage page) {
    Widget child;
    switch (page) {
      case NavPage.dashboard:
        child = const DashboardContent(key: ValueKey('dashboard'));
      case NavPage.products:
        child = const ProductsScreen(key: ValueKey('products'));
      case NavPage.orders:
        child = const OrdersScreen(key: ValueKey('orders'));
      case NavPage.analytics:
        child = const AnalyticsScreen(key: ValueKey('analytics'));
      case NavPage.settings:
        child = const SettingsScreen(key: ValueKey('settings'));
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      transitionBuilder: (child, animation) {
        final offsetAnimation = Tween<Offset>(
          begin: const Offset(-0.05, 0.0),
          end: Offset.zero,
        ).animate(animation);

        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: offsetAnimation, child: child),
        );
      },
      child: child,
    );
  }

  String _pageTitle(BuildContext context, NavPage page) {
    final t = AppLocalizations.of(context)!;
    switch (page) {
      case NavPage.dashboard:
        return t.dashboard;
      case NavPage.products:
        return t.products;
      case NavPage.orders:
        return t.orders;
      case NavPage.analytics:
        return t.analytics;
      case NavPage.settings:
        return t.settings;
    }
  }

}
