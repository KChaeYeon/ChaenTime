import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../domain/providers/task_provider.dart';
import '../../domain/providers/today_provider.dart';

class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(activeTasksProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('할 일')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSheet(context, ref),
        backgroundColor: AppTheme.primaryBlue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: tasksAsync.when(
        data: (tasks) {
          if (tasks.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle_outline_rounded,
                    size: 56, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  Text('할 일이 없습니다', style: AppTheme.caption),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            itemBuilder: (context, i) {
              final task = tasks[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: GestureDetector(
                    onTap: () => ref.read(taskToggleProvider.notifier)
                      .toggle(task.id, task.isCompleted),
                    child: Icon(
                      task.isCompleted
                        ? Icons.check_circle_rounded
                        : Icons.circle_outlined,
                      color: task.isCompleted
                        ? AppTheme.primaryBlue
                        : const Color(0xFFD1D5DB),
                    ),
                  ),
                  title: Text(
                    task.title,
                    style: TextStyle(
                      fontFamily: 'NotoSansKR',
                      decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : null,
                      color: task.isCompleted
                        ? const Color(0xFF9CA3AF)
                        : const Color(0xFF111827),
                    ),
                  ),
                  subtitle: task.dueDate != null
                    ? Text(
                        '${task.dueDate!.month}월 ${task.dueDate!.day}일',
                        style: AppTheme.caption,
                      )
                    : null,
                  trailing: _PriorityDot(priority: task.priority),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('오류: $e')),
      ),
    );
  }

  void _showAddSheet(BuildContext context, WidgetRef ref) {
    final titleCtrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20, 20, 20, 20 + MediaQuery.viewInsetsOf(ctx).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('새 할 일', style: AppTheme.titleMedium),
            const SizedBox(height: 16),
            TextField(
              controller: titleCtrl,
              autofocus: true,
              decoration: const InputDecoration(hintText: '할 일 입력'),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (titleCtrl.text.trim().isNotEmpty) {
                    ref.read(taskCreateProvider.notifier)
                      .createTask(title: titleCtrl.text.trim());
                    Navigator.pop(ctx);
                  }
                },
                child: const Text('추가'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriorityDot extends StatelessWidget {
  final int priority;
  const _PriorityDot({required this.priority});

  @override
  Widget build(BuildContext context) {
    if (priority == 0) return const SizedBox.shrink();
    final colors = [Colors.transparent, AppTheme.successGreen,
      AppTheme.warningAmber, AppTheme.errorRed];
    return Container(
      width: 8, height: 8,
      decoration: BoxDecoration(
        color: colors[priority], shape: BoxShape.circle),
    );
  }
}
