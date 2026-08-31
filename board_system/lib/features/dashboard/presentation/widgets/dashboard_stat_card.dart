import 'package:flutter/material.dart';
import 'package:board_system/core/core.dart';

class DashboardStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final double? diff;
  final String? diffLabel;

  const DashboardStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.diff,
    this.diffLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (diff != null) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          diff! > 0
                              ? Icons.arrow_upward
                              : diff! < 0
                              ? Icons.arrow_downward
                              : Icons.remove,
                          size: 14,
                          color: diff! > 0
                              ? AppColors.success
                              : diff! < 0
                              ? AppColors.error
                              : AppColors.textSecondaryDark,
                        ),
                        const SizedBox(width: 2),
                        Flexible(
                          child: Text(
                            '${diff!.abs().toStringAsFixed(diff! == diff!.roundToDouble() ? 0 : 2)} $diffLabel',
                            style: TextStyle(
                              fontSize: 11,
                              color: diff! > 0
                                  ? AppColors.success
                                  : diff! < 0
                                  ? AppColors.error
                                  : AppColors.textSecondaryDark,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
