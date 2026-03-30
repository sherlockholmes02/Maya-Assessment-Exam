import 'package:drift/drift.dart';
import 'package:maya_assessment_exam/core/database/app_database.dart';
import 'package:maya_assessment_exam/domain/entities/transaction/transaction.dart';

part 'transaction_dao.g.dart';

@DriftAccessor(tables: [TransactionsTable])
class TransactionDao extends DatabaseAccessor<AppDatabase>
    with _$TransactionDaoMixin {
  TransactionDao(super.db);

  Future<void> insert(Transaction transaction) {
    return into(transactionsTable).insert(
      TransactionsTableCompanion(
        // Potential future bug. Should have syncing with new id in back end
        id: Value(20000 + transaction.id),
        activity: Value(transaction.activity),
        completed: Value(transaction.completed),
        amount: Value(transaction.amount),
        date: Value(transaction.date),
      ),
    );
  }

  Future<void> insertMultipleEntries(List<Transaction> transactions) {
    final List<TransactionsTableCompanion> transactionTableDetails = [];

    for (var transaction in transactions) {
      transactionTableDetails.add(
        TransactionsTableCompanion(
          id: Value(transaction.id),
          activity: Value(transaction.activity),
          completed: Value(transaction.completed),
          amount: Value(transaction.amount),
          date: Value(transaction.date),
        ),
      );
    }

    return batch((batch) {
      batch.insertAllOnConflictUpdate(
        transactionsTable,
        transactionTableDetails,
      );
    });
  }

  Future<List<TransactionsTableData>> getTransactions() async {
    return select(transactionsTable).get();
  }

  Future<void> deleteTransactions() async {
    await delete(transactionsTable).go();
  }
}
