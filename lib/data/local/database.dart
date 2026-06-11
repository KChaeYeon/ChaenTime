import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'tables/tasks_table.dart';
import 'tables/events_table.dart';
import 'tables/projects_table.dart';
import 'tables/habits_table.dart';
import 'tables/notes_table.dart';
import 'daos/tasks_dao.dart';
import 'daos/events_dao.dart';
import 'daos/habits_dao.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    TasksTable,
    EventsTable,
    ProjectsTable,
    HabitsTable,
    HabitLogsTable,
    NotesTable,
  ],
  daos: [
    TasksDao,
    EventsDao,
    HabitsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      // 향후 마이그레이션 처리
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'chaentime.db'));
    return NativeDatabase.createInBackground(file);
  });
}

// Riverpod Provider
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
