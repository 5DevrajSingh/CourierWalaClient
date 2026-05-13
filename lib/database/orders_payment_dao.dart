
import 'package:courierwala/database/database_helper.dart';

class OrdersPaymentDao{
  final dbHelper = DatabaseHelper.instance;

  // ================= ORDERS =================

  Future<int> insertOrder(Map<String, dynamic> data) async {
    final db = await dbHelper.database;
    return db.insert("orders", data);
  }

  Future<List<Map<String, dynamic>>> getOrders(int userId) async {
    final db = await dbHelper.database;
    return db.query("orders", where: "userId = ?", whereArgs: [userId]);
  }

  // ================= PAYMENTS =================

  Future<int> insertPayment(Map<String, dynamic> data) async {
    final db = await dbHelper.database;
    return db.insert("payments", data);
  }

  Future<List<Map<String, dynamic>>> getPayments(int orderId) async {
    final db = await dbHelper.database;
    return db.query("payments", where: "orderId = ?", whereArgs: [orderId]);
  }
}