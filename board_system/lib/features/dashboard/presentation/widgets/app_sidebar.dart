import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/navigation_cubit.dart';
import '../cubit/navigation_state.dart';
import '../../../../l10n/app_localizations.dart';

class AppSidebar extends StatelessWidget {
  final bool expanded;
  final NavPage currentPage;

  const AppSidebar({super.key, this.expanded = true, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return SafeArea(
      top: false,
      child: Container(
        width: expanded ? 240 : 72,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border(
            right: BorderSide(color: Theme.of(context).dividerColor),
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  if (expanded) ...[
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        t.appTitle,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                  ],
                  const SizedBox(height: 32),
                  _SidebarItem(
                    icon: Icons.dashboard,
                    label: t.dashboard,
                    expanded: expanded,
                    selected: currentPage == NavPage.dashboard,
                    onTap: () =>
                        context.read<NavigationCubit>().goToDashboard(),
                  ),
                  _SidebarItem(
                    icon: Icons.inventory_2,
                    label: t.products,
                    expanded: expanded,
                    selected: currentPage == NavPage.products,
                    onTap: () => context.read<NavigationCubit>().goToProducts(),
                  ),
                  _SidebarItem(
                    icon: Icons.shopping_cart,
                    label: t.orders,
                    expanded: expanded,
                    selected: currentPage == NavPage.orders,
                    onTap: () => context.read<NavigationCubit>().goToOrders(),
                  ),
                  _SidebarItem(
                    icon: Icons.analytics,
                    label: t.analytics,
                    expanded: expanded,
                    selected: currentPage == NavPage.analytics,
                    onTap: () =>
                        context.read<NavigationCubit>().goToAnalytics(),
                  ),
                ],
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Divider(),
                  _SidebarItem(
                    icon: Icons.settings,
                    label: t.settings,
                    expanded: expanded,
                    selected: currentPage == NavPage.settings,
                    onTap: () => context.read<NavigationCubit>().goToSettings(),
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: expanded
                        ? Text(
                            '© ${DateTime.now().year} Alaa Morsy',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.color
                                      ?.withValues(alpha: 0.6),
                                ),
                            textAlign: TextAlign.center,
                          )
                        : Tooltip(
                            message: '© ${DateTime.now().year} Alaa Morsy',
                            child: Icon(
                              Icons.copyright,
                              size: 16,
                              color: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.color
                                  ?.withValues(alpha: 0.6),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool expanded;
  final bool selected;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    this.expanded = true,
    this.selected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).textTheme.bodyMedium?.color;

    if (!expanded) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Tooltip(
          message: label,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Icon(icon, color: color),
            ),
          ),
        ),
      );
    }

    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(label, style: TextStyle(color: color)),
      selected: selected,
      onTap: onTap,
    );
  }
}
