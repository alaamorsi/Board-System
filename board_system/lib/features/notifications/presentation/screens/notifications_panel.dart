import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:board_system/core/core.dart';
import '../cubit/notifications_cubit.dart';
import '../../../dashboard/presentation/cubit/navigation_cubit.dart';
import '../../../dashboard/presentation/cubit/navigation_state.dart';
import '../../../../l10n/app_localizations.dart';

/// Shows the notification panel as a modal bottom sheet.
void showNotificationsPanel(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: context.read<NotificationsCubit>()),
        BlocProvider.value(value: context.read<NavigationCubit>()),
      ],
      child: const _NotificationsPanelContent(),
    ),
  );
}

/// Confirmation dialog before clearing all notifications.
void _confirmClearAll(BuildContext context, AppLocalizations t) {
  showDialog(
    context: context,
    builder: (dialogCtx) => AlertDialog(
      icon: const Icon(Icons.delete_sweep_outlined, size: 32, color: AppColors.error),
      title: Text(t.clearAllNotifications),
      content: Text(t.clearAllNotificationsConfirm),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogCtx),
          child: Text(t.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.error),
          onPressed: () {
            Navigator.pop(dialogCtx);
            context.read<NotificationsCubit>().clearAll();
          },
          child: Text(t.clearAllNotifications),
        ),
      ],
    ),
  );
}

class _NotificationsPanelContent extends StatelessWidget {
  const _NotificationsPanelContent();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      minChildSize: 0.35,
      maxChildSize: 0.9,
      expand: false,
      builder: (ctx, scrollController) {
        return BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
            return Column(
              children: [
                // ── Handle bar ──
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).dividerColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),

                // ── Header ──
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      const Icon(Icons.notifications_active, size: 22),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          t.notifications,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                      if (state.unreadCount > 0)
                        TextButton.icon(
                          icon: const Icon(Icons.done_all, size: 16),
                          label: Text(t.markAllRead),
                          onPressed: () =>
                              context.read<NotificationsCubit>().markAllAsRead(),
                        ),
                      if (state.notifications.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.delete_sweep_outlined, size: 20),
                          tooltip: t.clearAllNotifications,
                          onPressed: () => _confirmClearAll(context, t),
                        ),
                    ],
                  ),
                ),
                const Divider(height: 1),

                // ── List ──
                Expanded(
                  child: state.notifications.isEmpty
                      ? _EmptyNotifications(t: t)
                      : ListView.separated(
                          controller: scrollController,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          itemCount: state.notifications.length,
                          separatorBuilder: (context2, index2) =>
                              const Divider(height: 1, indent: 72),
                          itemBuilder: (ctx, i) {
                            final notif = state.notifications[i];
                            return _NotificationTile(
                              notification: notif,
                              onTap: () {
                                context
                                    .read<NotificationsCubit>()
                                    .markAsRead(notif.id);
                                Navigator.pop(context);
                                context
                                    .read<NavigationCubit>()
                                    .goTo(NavPage.products);
                              },
                            );
                          },
                        ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback onTap;

  const _NotificationTile({
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final isUnread = !notification.isRead;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        color: isUnread
            ? AppColors.error.withValues(alpha: 0.05)
            : Colors.transparent,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Icon ──
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.inventory_2_outlined,
                color: AppColors.error,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),

            // ── Text ──
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          t.outOfStockTitle(notification.productName),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: isUnread
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                        ),
                      ),
                      if (isUnread)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.error,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    t.outOfStockBody,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.color
                              ?.withValues(alpha: 0.7),
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatTime(notification.createdAt),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.error.withValues(alpha: 0.7),
                          fontSize: 11,
                        ),
                  ),
                ],
              ),
            ),

            // ── Arrow ──
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: Theme.of(context).colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}

class _EmptyNotifications extends StatelessWidget {
  final AppLocalizations t;
  const _EmptyNotifications({required this.t});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.notifications_none_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 16),
          Text(
            t.noNotifications,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.color
                      ?.withValues(alpha: 0.5),
                ),
          ),
        ],
      ),
    );
  }
}
