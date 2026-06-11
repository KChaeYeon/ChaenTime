import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/local/tables/tasks_table.dart';
import '../../data/repositories/task_repository.dart';

/// 전체 활성 태스크 스트림
final activeTasksProvider = StreamProvider<List<TasksTableData>>((ref) {
  final repo = ref.watch(taskRepositoryProvider);
  return repo.watchActiveTasks();
});

/// 새 태스크 추가 Notifier
class TaskCreateNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> createTask({
    required String title,
    DateTime? dueDate,
    int priority = 0,
    String? description,
    String? projectId,
  }) async {
    state = const AsyncLoading();
    final repo = ref.read(taskRepositoryProvider);
    state = await AsyncValue.guard(() => repo.createTask(
      title: title,
      dueDate: dueDate,
      priority: priority,
      description: description,
      projectId: projectId,
    ));
    ref.invalidate(activeTasksProvider);
    ref.invalidate(todayTasksProviderAlias);
  }
}

// alias for cross-provider invalidation
// ignore: library_private_types_in_public_api
final todayTasksProviderAlias = FutureProvider<List<TasksTableData>>((ref) {
  final repo = ref.watch(taskRepositoryProvider);
  return repo.getTodayTasks();
});

final taskCreateProvider =
  AsyncNotifierProvider<TaskCreateNotifier, void>(TaskCreateNotifier.new);
