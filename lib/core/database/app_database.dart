import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:maya_assessment_exam/core/database/daos/transaction/transaction_dao.dart';
import 'package:maya_assessment_exam/core/database/daos/user/users_dao.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [UsersTable, TransactionsTable],
  daos: [UserDao, TransactionDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'app.sqlite'));
    return NativeDatabase(file);
  });
}

class UsersTable extends Table {
  TextColumn get username => text()();

  TextColumn? get name => text()();

  RealColumn get balance => real()();

  @override
  Set<Column> get primaryKey => {username};
}

class TransactionsTable extends Table {
  RealColumn get id => real()();

  TextColumn get activity => text()();

  BoolColumn? get completed => boolean()();

  RealColumn get amount => real()();

  TextColumn get date => text()();

  @override
  Set<Column> get primaryKey => {id};
}
