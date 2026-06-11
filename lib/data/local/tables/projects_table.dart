import 'package:drift/drift.dart';

class ProjectsTable extends Table {
  @override
  String get tableName => 'projects';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get colorHex => text().withDefault(const Constant('#1A56DB'))();
  TextColumn get iconName => text().nullable()();
  // 날짜
  DateTimeColumn get startDate => dateTime().nullable()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  // 상태 (active, completed, archived)
  TextColumn get status => text().withDefault(const Constant('active'))();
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
