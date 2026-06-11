import 'package:drift/drift.dart';

class HabitsTable extends Table {
  @override
  String get tableName => 'habits';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get iconName => text().nullable()();
  TextColumn get colorHex => text().withDefault(const Constant('#0E9F6E'))();
  // 반복 설정 (daily, weekly, custom)
  TextColumn get frequency => text().withDefault(const Constant('daily'))();
  TextColumn get targetDays => text().nullable()(); // JSON: [1,2,3,4,5] (월~금)
  IntColumn get targetCount => integer().withDefault(const Constant(1))();
  // 시간
  IntColumn get reminderHour => integer().nullable()();
  IntColumn get reminderMinute => integer().nullable()();
  // 목표 연결
  TextColumn get goalId => text().nullable()();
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

class HabitLogsTable extends Table {
  @override
  String get tableName => 'habit_logs';

  TextColumn get id => text()();
  TextColumn get habitId => text()();
  DateTimeColumn get date => dateTime()(); // 날짜 (시간은 00:00:00)
  IntColumn get count => integer().withDefault(const Constant(1))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(true))();
  TextColumn get note => text().nullable()();
  // 동기화
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get syncedAt => dateTime().nullable()();
  TextColumn get userId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
