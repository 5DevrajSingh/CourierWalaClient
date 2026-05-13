import '../model/AddressModel.dart';
import 'database_helper.dart';

class AddressDao {
  final dbHelper = DatabaseHelper.instance;

  /// INSERT
  Future<int> insertAddress(Map<String, dynamic> data) async {
    final db = await dbHelper.database;
    return await db.insert('addresses', data);
  }

  /// GET ALL ADDRESSES (optionally by userId)
  Future<List<AddressModel>> getAllAddresses({int? userId}) async {
    final db = await dbHelper.database;

    final result = await db.query(
      'addresses',
      where: userId != null ? 'userId = ?' : null,
      whereArgs: userId != null ? [userId] : null,
      orderBy: 'id DESC',
    );

    return result.map((e) => AddressModel.fromMap(e)).toList();
  }

  /// UPDATE ADDRESS
  Future<int> updateAddress(int id, Map<String, dynamic> data) async {
    final db = await dbHelper.database;

    return await db.update(
      'addresses',
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// DELETE ADDRESS
  Future<int> deleteAddress(int id) async {
    final db = await dbHelper.database;

    return await db.delete(
      'addresses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// GET DEFAULT ADDRESS (extra useful)
  Future<AddressModel?> getDefaultAddress(int userId) async {
    final db = await dbHelper.database;

    final result = await db.query(
      'addresses',
      where: 'userId = ? AND isDefault = 1',
      whereArgs: [userId],
      limit: 1,
    );

    if (result.isNotEmpty) {
      return AddressModel.fromMap(result.first);
    }
    return null;
  }
}