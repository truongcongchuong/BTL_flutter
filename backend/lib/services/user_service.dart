import 'package:postgres/postgres.dart';
import '../config/database.dart';
import '../models/user_model.dart';

class UserService {

  Future<User?> checkLogin(String? account, String? passwordHash) async {
    try {
      final conn = await DatabaseConfig.connect();

      final result = await conn.execute(
        Sql.named('''
          SELECT * 
          FROM users
          WHERE (email = @a OR phoneNumber = @a)
          AND password_hash = @p
        '''),
        parameters: {"a": account, "p": passwordHash},
      );

      if (result.isEmpty) {
        return null;
      }
      return User.fromRow(result.first);
    } catch (e) {
      print('DB error in checkLogin: $e');
      rethrow; // để controller xử lý 500
    }
  }



  Future<List<User>> getAllUsers() async {
    final conn = await DatabaseConfig.connect();
    final result = await conn.execute('SELECT * FROM users ORDER BY id');

    return result.map((row) => User.fromRow(row)).toList();
  }

  Future<User?> getUserById(int id) async {
    final conn = await DatabaseConfig.connect();

    final result = await conn.execute(
      Sql.named('SELECT * FROM users WHERE id = @id'),
      parameters: {"id": id}
    );

    if (result.isEmpty) return null;

    return User.fromRow(result.first);
  }

  Future<int> createUser(User user) async {
    final conn = await DatabaseConfig.connect();

    final result = await conn.execute(
      Sql.named('''
      INSERT INTO users (username, email, phoneNumber, password_hash, role, default_address)
      VALUES (@u, @e, @pn, @ph, @r, @da)
      RETURNING id;
      '''),
      parameters: {
        "u": user.username,
        "e": user.email,
        "pn": user.phoneNumber,
        "ph": user.passwordHash,
        "r": user.role,
        "da": user.defaultAddress,
      },
    );

    return result.first[0] as int;
  }


  Future<bool> deleteUser(int id) async {
    final conn = await DatabaseConfig.connect();
    try {
        await conn.execute(
        Sql.named('DELETE FROM users WHERE id = @id'),
        parameters: {"id": id},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateUserEmail(int id, String newEmail) async {
    final conn = await DatabaseConfig.connect();

    try {
      await conn.execute(
        Sql.named('UPDATE users SET email = @e WHERE id = @id'),
        parameters: {"e": newEmail, "id": id},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateUserPassword(int id, String newPasswordHash) async {
    final conn = await DatabaseConfig.connect();

    try {
      await conn.execute(
        Sql.named('UPDATE users SET password_hash = @p WHERE id = @id'),
        parameters: {"p": newPasswordHash, "id": id},
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
