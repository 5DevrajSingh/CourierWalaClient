import 'package:courierwala/database/database_helper.dart';

class TripDao {

  final dbHelper = DatabaseHelper.instance;

  /// INSERT TRIP
  Future<int> insertTrip(Map<String, dynamic> data,) async {
    final db = await dbHelper.database;
    return await db.insert('trip_table', data,);
  }

  /// GET ALL TRIPS
  Future<List<Map<String, dynamic>>> getTrips() async {
    final db = await dbHelper.database;
    return await db.query('trip_table', orderBy: 'id DESC',);
  }

  /// GET SINGLE TRIP
  Future<Map<String, dynamic>?> getTripById(int id,) async {
    final db = await dbHelper.database;
    final result = await db.query('trip_table',
      where: 'id=?',
      whereArgs: [id],
    );

    if (result.isNotEmpty) {
      return result.first;
    }

    return null;
  }

  /// UPDATE TRIP STATUS
  Future<int> updateTripStatus(int tripId, String status,) async {
    final db = await dbHelper.database;
    return await db.update(
      'trip_table',
      {
        "rideStatus": status,
      },
      where: 'id=?',
      whereArgs: [tripId],
    );
  }

  Future<int> updateTrip(
      int tripId,
      Map<String, dynamic> data,
      ) async {

    final db = await dbHelper.database;

    return await db.update(
      'trip_table',
      data,
      where: 'id = ?',
      whereArgs: [tripId],
    );
  }

  /// UPDATE DRIVER DETAILS
  Future<int> updateDriverDetails({

    required int tripId,
    required String driverName,
    required String driverPhone,
    required String driverVehicleNo,
    required String driverRating,

  }) async {

    final db = await dbHelper.database;

    return await db.update(
      'trip_table',
      {

        "driverName": driverName,
        "driverPhone": driverPhone,
        "driverVehicleNo": driverVehicleNo,
        "driverRating": driverRating,

      },
      where: 'id=?',
      whereArgs: [tripId],
    );
  }

  /// UPDATE PAYMENT STATUS
  Future<int> updatePaymentStatus(

      int tripId,
      String paymentStatus,

      ) async {

    final db = await dbHelper.database;

    return await db.update(
      'trip_table',
      {
        "paymentStatus": paymentStatus,
      },
      where: 'id=?',
      whereArgs: [tripId],
    );
  }

  /// DELETE TRIP
  Future<int> deleteTrip(
      int tripId,
      ) async {

    final db = await dbHelper.database;

    return await db.delete(
      'trip_table',
      where: 'id=?',
      whereArgs: [tripId],
    );
  }
}