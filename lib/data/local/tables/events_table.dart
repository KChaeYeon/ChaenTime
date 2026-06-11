import 'package:drift/drift.dart';

class EventsTable extends Table {
  @override
  String get tableName => 'events';

  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  // 시간
  DateTimeColumn get startTime => dateTime()();
  DateTimeColumn get endTime => dateTime()();
  BoolColumn get isAllDay => boolean().withDefault(const Constant(false))();
  // 위치
  TextColumn get location => text().nullable()();
  // Google Calendar 연동
  TextColumn get googleEventId => text().nullable()(); // Google Calendar ID
  TextColumn get calendarId => text().nullable()();
  TextColumn get colorHex => text().nullable()(); // 캘린더 색상
  // 소스 (local / google)
  TextColumn get source => text().withDefault(const Constant('local'))();
  // 반복 이벤트
  TextColumn get recurrenceRule => text().nullable()(); // RRULE
  TextColumn get recurringEventId => text().nullable()();
  // 소프트 삭제
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  // 동기화
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get syncedAt => dateTime().nullable()();
  TextColumn get userId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
