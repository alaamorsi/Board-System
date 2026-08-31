import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/navigation_cubit.dart';
import '../cubit/navigation_state.dart';
import '../../../../l10n/app_localizations.dart';

class AppDrawer extends StatelessWidget {
  final NavPage currentPage;

  const AppDrawer({super.key, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Drawer(
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: SizedBox(
                width: double.infinity,
                child: Text(
                  t.appTitle,
                  style: const TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            _DrawerItem(
              icon: Icons.dashboard,
              label: t.dashboard,
              selected: currentPage == NavPage.dashboard,
              onTap: () {
                context.read<NavigationCubit>().goToDashboard();
                Navigator.pop(context);
              },
            ),
            _DrawerItem(
              icon: Icons.inventory_2,
              label: t.products,
              selected: currentPage == NavPage.products,
              onTap: () {
                context.read<NavigationCubit>().goToProducts();
                Navigator.pop(context);
              },
            ),
            _DrawerItem(
              icon: Icons.shopping_cart,
              label: t.orders,
              selected: currentPage == NavPage.orders,
              onTap: () {
                context.read<NavigationCubit>().goToOrders();
                Navigator.pop(context);
              },
            ),
            _DrawerItem(
              icon: Icons.analytics,
              label: t.analytics,
              selected: currentPage == NavPage.analytics,
              onTap: () {
                context.read<NavigationCubit>().goToAnalytics();
                Navigator.pop(context);
              },
            ),
            const Divider(),
            _DrawerItem(
              icon: Icons.settings,
              label: t.settings,
              selected: currentPage == NavPage.settings,
              onTap: () {
                context.read<NavigationCubit>().goToSettings();
                Navigator.pop(context);
              },
            ),
            const Spacer(),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                '© ${DateTime.now().year} Alaa Morsy',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(
                    context,
                  ).textTheme.bodySmall?.color?.withValues(alpha: 0.6),
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: selected ? Theme.of(context).colorScheme.primary : null,
      ),
      title: Text(
        label,
        style: TextStyle(
          color: selected ? Theme.of(context).colorScheme.primary : null,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: selected,
      onTap: onTap,
    );
  }
}
