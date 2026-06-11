import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme.dart';
import '../../../data/local/tables/tasks_table.dart';
import '../../../domain/providers/today_provider.dart';

class TasksCard extends ConsumerWidget {
  const TasksCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(todayTasksProvider);

    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryBlue,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                const Text('오늘 할 일', style: AppTheme.titleMedium),
                const Spacer(),
                tasksAsync.when(
                  data: (tasks) {
                    final done = tasks.where((t) => t.isCompleted).length;
                    return Text(
                      '$done/${tasks.length}',
                      style: AppTheme.caption,
                    );
                  },
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                ),
              ],
            ),
          ),
          tasksAsync.when(
            data: (tasks) {
              if (tasks.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: _EmptyTasksPlaceholder(),
                );
              }
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: tasks.length,
                itemBuilder: (context, i) => _TaskTile(task: tasks[i]),
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text('불러오기 실패: $e', style: AppTheme.caption),
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskTile extends ConsumerWidget {
  final TasksTableData task;

  const _TaskTile({required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final priorityColor = _priorityColor(task.priority);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          // 체크박스
          GestureDetector(
            onTap: () {
              ref.read(taskToggleProvider.notifier)
                .toggle(task.id, task.isCompleted);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: task.isCompleted
                  ? AppTheme.primaryBlue
                  : Colors.transparent,
                border: Border.all(
                  color: task.isCompleted
                    ? AppTheme.primaryBlue
                    : const Color(0xFFD1D5DB),
                  width: 2,
                ),
              ),
              child: task.isCompleted
                ? const Icon(Icons.check, size: 14, color: Colors.white)
                : null,
            ),
          ),
          const SizedBox(width: 12),
          // 내용
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontFamily: 'NotoSansKR',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: task.isCompleted
                      ? const Color(0xFF9CA3AF)
                      : const Color(0xFF111827),
                    decoration: task.isCompleted
                      ? TextDecoration.lineThrough
                      : null,
                  ),
                ),
                if (task.dueDate != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    _dueDateLabel(task.dueDate!),
                    style: AppTheme.caption.copyWith(
                      color: _isDueDateOverdue(task.dueDate!)
                        ? AppTheme.errorRed
                        : const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ],
            ),
          ),
          // 우선순위 인디케이터
          if (task.priority > 0)
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(left: 8),
              decoration: BoxDecoration(
                color: priorityColor,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }

  Color _priorityColor(int priority) {
    switch (priority) {
      case 3: return AppTheme.errorRed;
      case 2: return AppTheme.warningAmber;
      case 1: return AppTheme.successGreen;
      default: return Colors.transparent;
    }
  }

  bool _isDueDateOverdue(DateTime due) {
    return due.isBefore(DateTime.now()) &&
      !(due.year == DateTime.now().year &&
        due.month == DateTime.now().month &&
        due.day == DateTime.now().day);
  }

  String _dueDateLabel(DateTime due) {
    final now = DateTime.now();
    if (due.year == now.year && due.month == now.month && due.day == now.day) {
      return '오늘';
    }
    return '${due.month}월 ${due.day}일';
  }
}

class _EmptyTasksPlaceholder extends StatelessWidget {
  const _EmptyTasksPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          '오늘 할 일이 없습니다 🎉',
          style: AppTheme.caption,
        ),
      ),
    );
  }
}
