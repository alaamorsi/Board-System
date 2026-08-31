import 'package:flutter/material.dart';

class DailyRevenueChart extends StatelessWidget {
  final Map<String, double> data;
  const DailyRevenueChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final entries = data.entries.toList();
    final isLargeDataset = entries.length > 10;
    final maxValue = entries.isEmpty
        ? 1.0
        : entries.map((e) => e.value).reduce((a, b) => a > b ? a : b).clamp(1.0, double.infinity);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(isLargeDataset ? 16 : 24),
        child: SizedBox(
          height: 220,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: entries.map((entry) {
              final fraction = entry.value / maxValue;
              final hasRevenue = entry.value > 0;

              return Expanded(
                child: Tooltip(
                  message: '${entry.key}: ${entry.value.toStringAsFixed(2)}',
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: isLargeDataset ? 1.5 : 4.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Value label above bar
                        SizedBox(
                          height: 18,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              hasRevenue ? entry.value.toStringAsFixed(0) : '0',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: isLargeDataset ? 9 : 11,
                                    fontWeight: hasRevenue ? FontWeight.bold : FontWeight.normal,
                                    color: hasRevenue
                                        ? Theme.of(context).colorScheme.primary
                                        : Theme.of(context).textTheme.bodySmall?.color?.withValues(alpha: 0.5),
                                  ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),

                        // Bar Container
                        Flexible(
                          child: FractionallySizedBox(
                            heightFactor: fraction.clamp(0.05, 1.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: hasRevenue
                                    ? Theme.of(context).colorScheme.primary
                                    : Theme.of(context).colorScheme.primary.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(isLargeDataset ? 2 : 4),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Date label below bar
                        SizedBox(
                          height: 16,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              entry.key,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: isLargeDataset ? 9 : 11,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
