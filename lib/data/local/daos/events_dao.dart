import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/events_table.dart';

part 'events_dao.g.dart';

@DriftAccessor(tables: [EventsTable])
class EventsDao extends DatabaseAccessor<AppDatabase> with _$EventsDaoMixin {
  EventsDao(super.db);

  // 특정 날짜의 이벤트
  Future<List<EventsTableData>> getEventsForDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return (select(eventsTable)
      ..where((e) =>
        e.isDeleted.equals(false) &
        e.startTime.isBiggerOrEqualValue(start) &
        e.startTime.isSmallerThanValue(end))
      ..orderBy([(e) => OrderingTerm(expression: e.startTime)]))
      .get();
  }

  // 날짜 범위 이벤트 스트림 (캘린더 뷰)
  Stream<List<EventsTableData>> watchEventsInRange(
    DateTime start, DateTime end) {
    return (select(eventsTable)
      ..where((e) =>
        e.isDeleted.equals(false) &
        e.startTime.isBiggerOrEqualValue(start) &
        e.startTime.isSmallerThanValue(end))
      ..orderBy([(e) => OrderingTerm(expression: e.startTime)]))
      .watch();
  }

  // Google Calendar 이벤트 upsert
  Future<void> upsertGoogleEvent(EventsTableCompanion event) async {
    await into(eventsTable).insertOnConflictUpdate(event);
  }

  // 생성
  Future<void> insertEvent(EventsTableCompanion event) =>
    into(eventsTable).insert(event);

  // 수정
  Future<void> updateEvent(EventsTableCompanion event) =>
    (update(eventsTable)..where((e) => e.id.equals(event.id.value)))
      .write(event);

  // 소프트 삭제
  Future<void> deleteEvent(String id) async {
    await (update(eventsTable)..where((e) => e.id.equals(id)))
      .write(EventsTableCompanion(
        isDeleted: const Value(true),
        updatedAt: Value(DateTime.now()),
      ));
  }

  // 동기화 미완료
  Future<List<EventsTableData>> getUnsyncedEvents() {
    return (select(eventsTable)
      ..where((e) =>
        e.isDeleted.equals(false) &
        (e.syncedAt.isNull() | e.syncedAt.isSmallerThan(e.updatedAt))))
      .get();
  }
}
