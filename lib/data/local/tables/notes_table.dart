import 'package:drift/drift.dart';

class NotesTable extends Table {
  @override
  String get tableName => 'notes';

  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get content => text().withDefault(const Constant(''))();
  // 분류
  TextColumn get tags => text().nullable()(); // JSON array
  TextColumn get folderId => text().nullable()();
  TextColumn get projectId => text().nullable()();
  // 고정
  BoolColumn get isPinned => boolean().withDefault(const Constant(false))();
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
