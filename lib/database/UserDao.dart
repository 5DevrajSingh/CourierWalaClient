

import 'database_helper.dart';

class UserDao {
  final dbProvider = DatabaseHelper.instance;

  // 👉 INSERT
  Future<int> insertUser(Map<String, dynamic> data) async {
    final db = await dbProvider.database;
    return db.insert("users", data);
  }

  // 👉 GET ALL
  Future<List<Map<String, dynamic>>> getUsers() async {
    final db = await dbProvider.database;
    return db.query("users");
  }

  // 👉 GET SINGLE USER
  Future<Map<String, dynamic>?> getUser() async {
    final db = await dbProvider.database;
    final result = await db.query("users", limit: 1);
    return result.isNotEmpty ? result.first : null;
  }

  // 👉 UPDATE USER (name, email, address etc.)
  Future<int> updateUser(int id, Map<String, dynamic> data) async {
    final db = await dbProvider.database;
    return db.update(
      "users",
      data,
      where: "id = ?",
      whereArgs: [id],
    );
  }

  // 👉 DELETE
  Future<int> deleteUser(int id) async {
    final db = await dbProvider.database;
    return db.delete("users", where: "id = ?", whereArgs: [id]);
  }
}