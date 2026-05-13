import 'package:courierwala/model/trip_model.dart';
import 'package:flutter/material.dart';

import '../../database/TripDao.dart';

class TripProvider extends ChangeNotifier {

  int? currentTripId;

  /// ---------------- USER DETAILS ----------------

  String bookingUserName = "";
  String bookingUserPhone = "";
  String bookingUserEmail = "";

  /// ---------------- PICKUP DETAILS ----------------

  String pickupAddress = "";
  double pickupLat = 0.0;
  double pickupLng = 0.0;

  String pickupPersonName = "";
  String pickupPersonPhone = "";

  /// ---------------- DROP DETAILS ----------------

  String dropAddress = "";
  double dropLat = 0.0;
  double dropLng = 0.0;

  String dropPersonName = "";
  String dropPersonPhone = "";

  /// ---------------- VEHICLE DETAILS ----------------

  String vehicleType = "";
  String fare = "";

  /// ---------------- TRIP DETAILS ----------------

  String distance = "";
  String duration = "";

  /// ---------------- DRIVER DETAILS ----------------

  bool isSearchingDriver = false;

  bool isDriverAssigned = false;

  String driverName = "";
  String driverPhone = "";
  String driverVehicleNumber = "";
  String driverRating = "";

  String rideStatus = "pending";
  List<TripModel> currentOrderList = [];
  List<TripModel> previousOrderList = [];
  String paymentStatus = "pending";
  bool isLoadingOrders = false;

  Future<void> createTrip({

    /// USER
    required String bookingUserName,
    required String bookingUserPhone,
    required String bookingUserEmail,

    /// PICKUP
    required String pickupAddress,
    required double pickupLat,
    required double pickupLng,
    required String pickupPersonName,
    required String pickupPersonPhone,

    /// DROP
    required String dropAddress,
    required double dropLat,
    required double dropLng,
    required String dropPersonName,
    required String dropPersonPhone,

    /// VEHICLE
    required String vehicleType,
    required String fare,

    /// TRIP
    required String distance,
    required String duration,

  }) async {

    /// USER
    this.bookingUserName = bookingUserName;
    this.bookingUserPhone = bookingUserPhone;
    this.bookingUserEmail = bookingUserEmail;

    /// PICKUP
    this.pickupAddress = pickupAddress;
    this.pickupLat = pickupLat;
    this.pickupLng = pickupLng;
    this.pickupPersonName = pickupPersonName;
    this.pickupPersonPhone = pickupPersonPhone;

    /// DROP
    this.dropAddress = dropAddress;
    this.dropLat = dropLat;
    this.dropLng = dropLng;
    this.dropPersonName = dropPersonName;
    this.dropPersonPhone = dropPersonPhone;

    /// VEHICLE
    this.vehicleType = vehicleType;
    this.fare = fare;

    /// TRIP
    this.distance = distance;
    this.duration = duration;

    /// STATUS
    rideStatus = "searching";

    /// SAVE DB
    await saveTripToDb();

    debugPrint("Trip User => $bookingUserName");

    debugPrint("Pickup => $pickupAddress");

    debugPrint("Drop => $dropAddress");

    debugPrint("Vehicle => $vehicleType");

    debugPrint("Fare => $fare");

    debugPrint("Ride Status => $rideStatus");

    notifyListeners();
  }

  Future<void> updateDriverDetails({
    required String driverName,
    required String driverPhone,
    required String driverVehicleNo,
    required String driverRating,
  }) async {

    this.driverName = driverName;
    this.driverPhone = driverPhone;
    this.driverVehicleNumber = driverVehicleNo;
    this.driverRating = driverRating;

    rideStatus = "driver_assigned";

    /// UPDATE LIST

    final index = currentOrderList.indexWhere(
          (trip) => trip.id == currentTripId,
    );

    if (index != -1) {

      currentOrderList[index].driverName =
          driverName;

      currentOrderList[index].driverPhone =
          driverPhone;

      currentOrderList[index].driverVehicleNo =
          driverVehicleNo;

      currentOrderList[index].driverRating =
          driverRating;

      currentOrderList[index].rideStatus =
      "driver_assigned";
    }

    notifyListeners();

    /// UPDATE DATABASE

    await TripDao().updateTrip(
      currentTripId!,
      {
        "driverName": driverName,
        "driverPhone": driverPhone,
        "driverVehicleNo": driverVehicleNo,
        "driverRating": driverRating,
        "rideStatus": "driver_assigned",
      },
    );
  }

  Future<void> getAllOrders() async {

    isLoadingOrders = true;

    notifyListeners();

    final data = await TripDao().getTrips();

    currentOrderList.clear();

    previousOrderList.clear();

    for (var item in data) {

      TripModel trip = TripModel.fromMap(item);

      /// CURRENT ORDERS
      if (
      trip.rideStatus != "completed" &&
          trip.rideStatus != "cancelled"
      ) {

        currentOrderList.add(trip);

      } else {

        /// PREVIOUS ORDERS
        previousOrderList.add(trip);
      }
    }

    isLoadingOrders = false;

    notifyListeners();
  }


  Future<void> saveTripToDb() async {

    TripModel trip = TripModel(

      bookingUserName: bookingUserName,
      bookingUserPhone: bookingUserPhone,
      bookingUserEmail: bookingUserEmail,

      pickupAddress: pickupAddress,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      pickupPersonName: pickupPersonName,
      pickupPersonPhone: pickupPersonPhone,

      dropAddress: dropAddress,
      dropLat: dropLat,
      dropLng: dropLng,
      dropPersonName: dropPersonName,
      dropPersonPhone: dropPersonPhone,

      vehicleType: vehicleType,
      fare: fare,

      distance: distance,
      duration: duration,

      driverName: driverName,
      driverPhone: driverPhone,
      driverVehicleNo: driverVehicleNumber,
      driverRating: driverRating,

      rideStatus: rideStatus,
      paymentStatus: paymentStatus,

      createdAt: DateTime.now().toString(),
    );

    currentTripId =
    await TripDao().insertTrip(
      trip.toMap(),
    );

    trip.id = currentTripId;

    /// REMOVE OLD ACTIVE ORDER

    currentOrderList.removeWhere(
          (e) =>
      e.rideStatus != "completed" &&
          e.rideStatus != "cancelled",
    );

    /// ADD NEW ORDER

    currentOrderList.insert(0, trip);

    notifyListeners();

    debugPrint(
      "Trip Saved ID => $currentTripId",
    );
  }

  Future<void> updateRideStatus(String status,) async {

    rideStatus = status;

    /// DATABASE UPDATE

    await TripDao().updateTrip(
      currentTripId!,
      {
        "rideStatus": status,
      },
    );

    /// FIND ORDER

    final index = currentOrderList.indexWhere(
          (trip) => trip.id == currentTripId,
    );

    if (index != -1) {

      /// UPDATE STATUS

      currentOrderList[index].rideStatus =
          status;

      /// COMPLETED

      if (
      status == "completed" ||
          status == "cancelled"
      ) {

        TripModel completedTrip =
        currentOrderList[index];

        completedTrip.rideStatus = status;

        /// MOVE TO PREVIOUS

        previousOrderList.insert(
          0,
          completedTrip,
        );

        /// REMOVE CURRENT

        currentOrderList.removeAt(index);

        /// RESET

        currentTripId = null;

        rideStatus = "pending";

        driverName = "";
        driverPhone = "";
        driverVehicleNumber = "";
        driverRating = "";

        isDriverAssigned = false;
        isSearchingDriver = false;
      }
    }

    notifyListeners();
  }


  Future<void> startSearchingDriver() async {

    isSearchingDriver = true;

    notifyListeners();

    await Future.delayed(const Duration(seconds: 5));

    driverName = "Rahul Sharma";

    driverPhone = "9876543210";

    driverVehicleNumber = "DL01AB1234";

    driverRating = "4.8";

    isSearchingDriver = false;

    isDriverAssigned = true;

    rideStatus = "driver_assigned";

    notifyListeners();
  }

  void updatePaymentStatus(String status) {

    paymentStatus = status;

    notifyListeners();
  }


  bool get hasActiveOrder {

    return currentOrderList.any(

          (trip) =>

      trip.rideStatus != "pending" &&
          trip.rideStatus != "completed" &&
          trip.rideStatus != "cancelled",
    );
  }


  TripModel? get activeOrder {

    try {

      return currentOrderList.firstWhere(

            (trip) =>

        trip.rideStatus != "pending" &&
            trip.rideStatus != "completed" &&
            trip.rideStatus != "cancelled",
      );

    } catch (e) {

      return null;
    }
  }

  /// Temporary testing ke liye
  Future<void> simulateRideFlow() async {

    await Future.delayed(const Duration(seconds: 5));
    await updateRideStatus("driver_reached_pickup");

    await Future.delayed(const Duration(seconds: 5));
    await updateRideStatus("parcel_picked");

    await Future.delayed(const Duration(seconds: 5));
    await updateRideStatus("going_to_drop");

    await Future.delayed(const Duration(seconds: 5));
    await updateRideStatus("driver_reached_drop");

    await Future.delayed(const Duration(seconds: 5));
    await updateRideStatus("parcel_delivered");

    await Future.delayed(const Duration(seconds: 3));
    await updateRideStatus("payment_success");

    await Future.delayed(const Duration(seconds: 2));
    await updateRideStatus("completed");

    /// IMPORTANT

    await getAllOrders();
  }

}