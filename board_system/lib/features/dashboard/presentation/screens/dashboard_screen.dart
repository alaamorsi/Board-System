import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:board_system/core/core.dart';
import '../cubit/navigation_cubit.dart';
import '../cubit/navigation_state.dart';
import '../../../products/presentation/cubit/products_cubit.dart';
import '../../../products/presentation/screens/products_screen.dart';
import '../../../orders/presentation/screens/orders_screen.dart';
import '../../../analytics/presentation/screens/analytics_screen.dart';
import '../../../settings/presentation/screens/settings_screen.dart';
import '../../../notifications/presentation/cubit/notifications_cubit.dart';
import '../../../notifications/presentation/screens/notifications_panel.dart';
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
    return BlocListener<ProductsCubit, ProductsState>(
      listenWhen: (prev, curr) => prev.products != curr.products,
      listener: (context, productsState) {
        context.read<NotificationsCubit>().syncFromProducts(productsState.products);
      },
      child: BlocBuilder<NavigationCubit, NavPage>(
        builder: (context, currentPage) {
          return Scaffold(
            appBar: AppBar(
              title: Text(_pageTitle(context, currentPage)),
              actions: [
                _NotificationBell(),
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
      ),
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

/// Bell icon with animated unread badge.
class _NotificationBell extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        final unread = state.unreadCount;
        return Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Icon(
                  unread > 0
                      ? Icons.notifications_active
                      : Icons.notifications_outlined,
                  key: ValueKey(unread > 0),
                ),
              ),
              tooltip: AppLocalizations.of(context)!.notifications,
              onPressed: () => showNotificationsPanel(context),
            ),
            if (unread > 0)
              Positioned(
                top: 6,
                right: 6,
                child: IgnorePointer(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                    child: Text(
                      unread > 99 ? '99+' : '$unread',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
