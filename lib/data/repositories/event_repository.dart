import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/uuid_util.dart';
import '../local/database.dart';
import '../local/tables/events_table.dart';

class EventRepository {
  final AppDatabase _db;

  EventRepository(this._db);

  // 오늘 이벤트
  Future<List<EventsTableData>> getTodayEvents() {
    return _db.eventsDao.getEventsForDate(DateTime.now());
  }

  // 날짜 이벤트
  Future<List<EventsTableData>> getEventsForDate(DateTime date) {
    return _db.eventsDao.getEventsForDate(date);
  }

  // 날짜 범위 스트림
  Stream<List<EventsTableData>> watchEventsInRange(
      DateTime start, DateTime end) {
    return _db.eventsDao.watchEventsInRange(start, end);
  }

  // Google Calendar 이벤트 동기화
  Future<void> syncGoogleEvent({
    required String googleEventId,
    required String calendarId,
    required String title,
    required DateTime startTime,
    required DateTime endTime,
    String? description,
    String? location,
    String? colorHex,
    bool isAllDay = false,
    String? userId,
  }) async {
    final id = generateUuid();
    final now = DateTime.now();
    await _db.eventsDao.upsertGoogleEvent(
      EventsTableCompanion.insert(
        id: id,
        title: title,
        startTime: startTime,
        endTime: endTime,
        description: Value(description),
        location: Value(location),
        colorHex: Value(colorHex ?? '#7E3AF2'),
        googleEventId: Value(googleEventId),
        calendarId: Value(calendarId),
        source: const Value('google'),
        isAllDay: Value(isAllDay),
        userId: Value(userId),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  // 로컬 이벤트 생성
  Future<void> createEvent({
    required String title,
    required DateTime startTime,
    required DateTime endTime,
    String? description,
    String? location,
    bool isAllDay = false,
    String? userId,
  }) async {
    final now = DateTime.now();
    await _db.eventsDao.insertEvent(
      EventsTableCompanion.insert(
        id: generateUuid(),
        title: title,
        startTime: startTime,
        endTime: endTime,
        description: Value(description),
        location: Value(location),
        source: const Value('local'),
        isAllDay: Value(isAllDay),
        userId: Value(userId),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }
}

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return EventRepository(db);
});
