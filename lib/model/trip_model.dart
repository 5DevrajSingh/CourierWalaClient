class TripModel {

  int? id;

  /// USER
  String bookingUserName;
  String bookingUserPhone;
  String bookingUserEmail;

  /// PICKUP
  String pickupAddress;
  double pickupLat;
  double pickupLng;
  String pickupPersonName;
  String pickupPersonPhone;

  /// DROP
  String dropAddress;
  double dropLat;
  double dropLng;
  String dropPersonName;
  String dropPersonPhone;

  /// VEHICLE
  String vehicleType;
  String fare;

  /// TRIP
  String distance;
  String duration;

  /// DRIVER
  String driverName;
  String driverPhone;
  String driverVehicleNo;
  String driverRating;

  /// STATUS
  String rideStatus;

  /// PAYMENT
  String paymentStatus;

  /// DATE
  String createdAt;

  TripModel({
    this.id,

    required this.bookingUserName,
    required this.bookingUserPhone,
    required this.bookingUserEmail,

    required this.pickupAddress,
    required this.pickupLat,
    required this.pickupLng,
    required this.pickupPersonName,
    required this.pickupPersonPhone,

    required this.dropAddress,
    required this.dropLat,
    required this.dropLng,
    required this.dropPersonName,
    required this.dropPersonPhone,

    required this.vehicleType,
    required this.fare,

    required this.distance,
    required this.duration,

    required this.driverName,
    required this.driverPhone,
    required this.driverVehicleNo,
    required this.driverRating,

    required this.rideStatus,
    required this.paymentStatus,

    required this.createdAt,
  });

  Map<String, dynamic> toMap() {

    return {

      "id": id,

      "bookingUserName": bookingUserName,
      "bookingUserPhone": bookingUserPhone,
      "bookingUserEmail": bookingUserEmail,

      "pickupAddress": pickupAddress,
      "pickupLat": pickupLat,
      "pickupLng": pickupLng,
      "pickupPersonName": pickupPersonName,
      "pickupPersonPhone": pickupPersonPhone,

      "dropAddress": dropAddress,
      "dropLat": dropLat,
      "dropLng": dropLng,
      "dropPersonName": dropPersonName,
      "dropPersonPhone": dropPersonPhone,

      "vehicleType": vehicleType,
      "fare": fare,

      "distance": distance,
      "duration": duration,

      "driverName": driverName,
      "driverPhone": driverPhone,
      "driverVehicleNo": driverVehicleNo,
      "driverRating": driverRating,

      "rideStatus": rideStatus,
      "paymentStatus": paymentStatus,

      "createdAt": createdAt,
    };
  }

  factory TripModel.fromMap(Map<String, dynamic> map) {

    return TripModel(

      id: map["id"],

      bookingUserName: map["bookingUserName"],
      bookingUserPhone: map["bookingUserPhone"],
      bookingUserEmail: map["bookingUserEmail"],

      pickupAddress: map["pickupAddress"],
      pickupLat: map["pickupLat"],
      pickupLng: map["pickupLng"],
      pickupPersonName: map["pickupPersonName"],
      pickupPersonPhone: map["pickupPersonPhone"],

      dropAddress: map["dropAddress"],
      dropLat: map["dropLat"],
      dropLng: map["dropLng"],
      dropPersonName: map["dropPersonName"],
      dropPersonPhone: map["dropPersonPhone"],

      vehicleType: map["vehicleType"],
      fare: map["fare"],

      distance: map["distance"],
      duration: map["duration"],

      driverName: map["driverName"],
      driverPhone: map["driverPhone"],
      driverVehicleNo: map["driverVehicleNo"],
      driverRating: map["driverRating"],

      rideStatus: map["rideStatus"],
      paymentStatus: map["paymentStatus"],

      createdAt: map["createdAt"],
    );
  }
}