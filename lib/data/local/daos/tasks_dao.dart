import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/tasks_table.dart';

part 'tasks_dao.g.dart';

@DriftAccessor(tables: [TasksTable])
class TasksDao extends DatabaseAccessor<AppDatabase> with _$TasksDaoMixin {
  TasksDao(super.db);

  // 오늘 마감 태스크 조회 (Today View)
  Future<List<TasksTableData>> getTodayTasks(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(tasksTable)
      ..where((t) =>
        t.isDeleted.equals(false) &
        t.isCompleted.equals(false) &
        t.dueDate.isBetweenValues(start, end)))
      .get();
  }

  // 미완료 태스크 (마감 초과 포함)
  Stream<List<TasksTableData>> watchActiveTasks() {
    return (select(tasksTable)
      ..where((t) =>
        t.isDeleted.equals(false) &
        t.isCompleted.equals(false))
      ..orderBy([
        (t) => OrderingTerm(expression: t.priority, mode: OrderingMode.desc),
        (t) => OrderingTerm(expression: t.dueDate),
      ]))
      .watch();
  }

  // 완료 처리
  Future<void> completeTask(String id) async {
    await (update(tasksTable)..where((t) => t.id.equals(id)))
      .write(TasksTableCompanion(
        isCompleted: const Value(true),
        completedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ));
  }

  // 미완료로 되돌리기
  Future<void> uncompleteTask(String id) async {
    await (update(tasksTable)..where((t) => t.id.equals(id)))
      .write(TasksTableCompanion(
        isCompleted: const Value(false),
        completedAt: const Value(null),
        updatedAt: Value(DateTime.now()),
      ));
  }

  // 생성
  Future<void> insertTask(TasksTableCompanion task) =>
    into(tasksTable).insert(task);

  // 수정
  Future<void> updateTask(TasksTableCompanion task) =>
    (update(tasksTable)..where((t) => t.id.equals(task.id.value)))
      .write(task);

  // 소프트 삭제
  Future<void> deleteTask(String id) async {
    await (update(tasksTable)..where((t) => t.id.equals(id)))
      .write(TasksTableCompanion(
        isDeleted: const Value(true),
        updatedAt: Value(DateTime.now()),
      ));
  }

  // 동기화 미완료 태스크
  Future<List<TasksTableData>> getUnsyncedTasks() {
    return (select(tasksTable)
      ..where((t) => t.syncedAt.isNull() | t.syncedAt.isSmallerThan(t.updatedAt)))
      .get();
  }
}
