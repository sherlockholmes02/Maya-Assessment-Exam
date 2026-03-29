import 'package:drift/drift.dart';
import 'package:maya_assessment_exam/core/database/app_database.dart';
import 'package:maya_assessment_exam/domain/entities/user/user_entity.dart';

part 'users_dao.g.dart';

@DriftAccessor(tables: [UsersTable])
class UserDao extends DatabaseAccessor<AppDatabase> with _$UserDaoMixin {
  UserDao(super.db);

  Future<void> insert(User user) {
    return into(usersTable).insert(
      UsersTableCompanion(
        name: Value(user.name),
        username: Value(user.username),
        balance: Value(user.balance),
      ),
    );
  }

  Future<void> updateUser(User user) {
    // 'users' is the generated table instance
    return update(usersTable).replace(
      UsersTableData(
        username: user.username,
        name: user.name,
        balance: user.balance,
      ),
    );
  }

  Future<UsersTableData?> getUser() {
    return select(usersTable).getSingleOrNull();
  }

  Future<void> deleteUser() async {
    await delete(usersTable).go();
  }
}
