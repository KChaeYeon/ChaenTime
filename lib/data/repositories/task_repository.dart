import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/uuid_util.dart';
import '../local/database.dart';
import '../local/tables/tasks_table.dart';

class TaskRepository {
  final AppDatabase _db;

  TaskRepository(this._db);

  // 오늘 태스크
  Future<List<TasksTableData>> getTodayTasks() {
    return _db.tasksDao.getTodayTasks(DateTime.now());
  }

  // 활성 태스크 스트림
  Stream<List<TasksTableData>> watchActiveTasks() {
    return _db.tasksDao.watchActiveTasks();
  }

  // 생성
  Future<void> createTask({
    required String title,
    String? description,
    DateTime? dueDate,
    int priority = 0,
    String? projectId,
    String? userId,
  }) async {
    final now = DateTime.now();
    await _db.tasksDao.insertTask(
      TasksTableCompanion.insert(
        id: generateUuid(),
        title: title,
        description: Value(description),
        dueDate: Value(dueDate),
        priority: Value(priority),
        projectId: Value(projectId),
        userId: Value(userId),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  // 완료 토글
  Future<void> toggleTask(String id, bool isCompleted) async {
    if (isCompleted) {
      await _db.tasksDao.completeTask(id);
    } else {
      await _db.tasksDao.uncompleteTask(id);
    }
  }

  // 삭제
  Future<void> deleteTask(String id) => _db.tasksDao.deleteTask(id);
}

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return TaskRepository(db);
});
