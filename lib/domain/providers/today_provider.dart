import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/local/tables/events_table.dart';
import '../../data/local/tables/tasks_table.dart';
import '../../data/repositories/event_repository.dart';
import '../../data/repositories/task_repository.dart';

/// 오늘 이벤트 Provider
final todayEventsProvider = FutureProvider<List<EventsTableData>>((ref) {
  final repo = ref.watch(eventRepositoryProvider);
  return repo.getTodayEvents();
});

/// 오늘 태스크 Provider
final todayTasksProvider = FutureProvider<List<TasksTableData>>((ref) {
  final repo = ref.watch(taskRepositoryProvider);
  return repo.getTodayTasks();
});

/// 완료된 오늘 태스크 수
final todayCompletedCountProvider = FutureProvider<int>((ref) async {
  final tasks = await ref.watch(todayTasksProvider.future);
  return tasks.where((t) => t.isCompleted).length;
});

/// 태스크 완료 토글 Notifier
class TaskToggleNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> toggle(String taskId, bool currentCompleted) async {
    final repo = ref.read(taskRepositoryProvider);
    await repo.toggleTask(taskId, !currentCompleted);
    ref.invalidate(todayTasksProvider);
  }
}

final taskToggleProvider =
  AsyncNotifierProvider<TaskToggleNotifier, void>(TaskToggleNotifier.new);
