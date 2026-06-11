import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme.dart';
import '../../../domain/providers/today_provider.dart';

class SummaryStrip extends ConsumerWidget {
  const SummaryStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(todayTasksProvider);
    final eventsAsync = ref.watch(todayEventsProvider);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // 일정 수
            Expanded(
              child: eventsAsync.when(
                data: (events) => _StatCell(
                  label: '오늘 일정',
                  value: '${events.length}개',
                  icon: Icons.event_rounded,
                  color: AppTheme.googlePurple,
                ),
                loading: () => const _StatCell(
                  label: '오늘 일정',
                  value: '-',
                  icon: Icons.event_rounded,
                  color: AppTheme.googlePurple,
                ),
                error: (_, __) => const _StatCell(
                  label: '오늘 일정',
                  value: '?',
                  icon: Icons.event_rounded,
                  color: AppTheme.googlePurple,
                ),
              ),
            ),
            const VerticalDivider(indent: 8, endIndent: 8),
            // 할 일 수
            Expanded(
              child: tasksAsync.when(
                data: (tasks) => _StatCell(
                  label: '할 일',
                  value: '${tasks.where((t) => !t.isCompleted).length}개',
                  icon: Icons.check_circle_outline_rounded,
                  color: AppTheme.primaryBlue,
                ),
                loading: () => const _StatCell(
                  label: '할 일',
                  value: '-',
                  icon: Icons.check_circle_outline_rounded,
                  color: AppTheme.primaryBlue,
                ),
                error: (_, __) => const _StatCell(
                  label: '할 일',
                  value: '?',
                  icon: Icons.check_circle_outline_rounded,
                  color: AppTheme.primaryBlue,
                ),
              ),
            ),
            const VerticalDivider(indent: 8, endIndent: 8),
            // 완료율
            Expanded(
              child: tasksAsync.when(
                data: (tasks) {
                  final total = tasks.length;
                  final done = tasks.where((t) => t.isCompleted).length;
                  final pct = total == 0 ? 0 : (done / total * 100).round();
                  return _StatCell(
                    label: '완료율',
                    value: '$pct%',
                    icon: Icons.bar_chart_rounded,
                    color: AppTheme.successGreen,
                  );
                },
                loading: () => const _StatCell(
                  label: '완료율',
                  value: '-',
                  icon: Icons.bar_chart_rounded,
                  color: AppTheme.successGreen,
                ),
                error: (_, __) => const _StatCell(
                  label: '완료율',
                  value: '?',
                  icon: Icons.bar_chart_rounded,
                  color: AppTheme.successGreen,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCell({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'NotoSansKR',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: AppTheme.caption),
      ],
    );
  }
}
