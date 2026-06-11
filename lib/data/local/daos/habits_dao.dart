import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/habits_table.dart';

part 'habits_dao.g.dart';

@DriftAccessor(tables: [HabitsTable, HabitLogsTable])
class HabitsDao extends DatabaseAccessor<AppDatabase> with _$HabitsDaoMixin {
  HabitsDao(super.db);

  // 활성 습관 스트림
  Stream<List<HabitsTableData>> watchActiveHabits() {
    return (select(habitsTable)
      ..where((h) => h.isDeleted.equals(false))
      ..orderBy([(h) => OrderingTerm(expression: h.createdAt)]))
      .watch();
  }

  // 특정 날짜 습관 로그
  Future<List<HabitLogsTableData>> getLogsForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(habitLogsTable)
      ..where((l) =>
        l.date.isBiggerOrEqualValue(start) &
        l.date.isSmallerThanValue(end)))
      .get();
  }

  // 습관 완료 기록
  Future<void> logHabit(HabitLogsTableCompanion log) =>
    into(habitLogsTable).insertOnConflictUpdate(log);

  // 습관 생성
  Future<void> insertHabit(HabitsTableCompanion habit) =>
    into(habitsTable).insert(habit);

  // 소프트 삭제
  Future<void> deleteHabit(String id) async {
    await (update(habitsTable)..where((h) => h.id.equals(id)))
      .write(HabitsTableCompanion(
        isDeleted: const Value(true),
        updatedAt: Value(DateTime.now()),
      ));
  }
}
