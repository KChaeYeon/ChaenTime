import 'package:drift/drift.dart';

class TasksTable extends Table {
  @override
  String get tableName => 'tasks';

  // PK
  TextColumn get id => text()();
  // 내용
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  // 상태
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get completedAt => dateTime().nullable()();
  // 우선순위 (0=없음, 1=낮음, 2=보통, 3=높음)
  IntColumn get priority => integer().withDefault(const Constant(0))();
  // 날짜
  DateTimeColumn get dueDate => dateTime().nullable()();
  DateTimeColumn get startDate => dateTime().nullable()();
  // 분류
  TextColumn get projectId => text().nullable()();
  TextColumn get tags => text().nullable()(); // JSON array string
  // 반복 (JSON: {"type":"weekly","days":[1,3,5]})
  TextColumn get repeatRule => text().nullable()();
  // 소요 시간 (분)
  IntColumn get estimatedMinutes => integer().nullable()();
  // 소프트 삭제
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  // 동기화
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get syncedAt => dateTime().nullable()();
  // Supabase 사용자 ID
  TextColumn get userId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
