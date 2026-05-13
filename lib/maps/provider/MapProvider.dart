import 'dart:convert';

import 'package:courierwala/utility/AppStrings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;

class MapProvider extends ChangeNotifier {
  LatLng? pickupLatLng;
  LatLng? dropLatLng;

  // searching / accepted
  String bookingStatus = "searching";
  Map<String, dynamic>? driverData;

  String pickupAddress = "";
  String dropAddress = "";

  String? distanceText;
  String? durationText;

  String userName = "";
  String userPhone = "";

  String pickupName = "";
  String pickupPhone = "";

  String dropName = "";
  String dropPhone = "";

  /// selected vehicle
  String? selectedVehicle;

  /// fares
  double bikeFare = 0;
  double miniFare = 0;
  double truckFare = 0;

  /// selected fare
  double selectedFare = 0;

  double? distanceInMeters;

  double get distanceInKm => (distanceInMeters ?? 0) / 1000;

  /// VEHICLE TRIP TYPE FLOW
  String? selectedVehicleType;
  String? selectedTripType;
  bool isVehicleFlow = false;


  Set<Marker> markers = {};
  List<LatLng> polylineCoordinates = [];

  bool isRouteLoading = false;
  bool isSelectingPickup = true;

  List<dynamic> placePredictions = [];
  bool isSearching = false;

  /// 🔑 Replace with your API key
  final String googleApiKey = "${AppStrings.googleMapKey}";


  void setVehicleType(String vehicle) {

    selectedVehicleType = vehicle;

    notifyListeners();
  }

  void setTripType(String tripType) {

    selectedTripType = tripType;

    notifyListeners();
  }

  void setBookingFlow(bool value) {

    isVehicleFlow = value;

    notifyListeners();
  }


  Future<void> searchPlaces(String input) async {
    if (input.isEmpty) {
      placePredictions = [];
      notifyListeners();
      return;
    }

    isSearching = true;
    notifyListeners();

    final url =
        "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=AIzaSyDB1kXyzibGUZdLyOVatiLdnb3p3njo5fk&components=country:in";

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    placePredictions = data["predictions"];

    isSearching = false;
    notifyListeners();
  }


  /// ✅ Get current location (auto pickup)
  Future<void> getCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    LatLng latLng = LatLng(position.latitude, position.longitude);

    String address = await getAddressFromLatLng(latLng);

    pickupLatLng = latLng;
    pickupAddress = address;

    _updateMarkers();

    notifyListeners();
  }

  /// ✅ Map tap se pickup/drop set
  Future<void> setLocationFromMap(LatLng latLng) async {
    String address = await getAddressFromLatLng(latLng);

    if (isSelectingPickup) {
      pickupLatLng = latLng;
      pickupAddress = address;
    } else {
      dropLatLng = latLng;
      dropAddress = address;
    }

    _updateMarkers();

    /// 🔥 Dono available ho to route draw karo
    // if (pickupLatLng != null && dropLatLng != null) {
    //    await drawRoute();
    // }

    notifyListeners();
  }

  /// ✅ Reverse geocoding
  Future<String> getAddressFromLatLng(LatLng latLng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latLng.latitude,
        latLng.longitude,
      );

      if (placemarks.isEmpty) return "Unknown location";

      final place = placemarks.first;

      /// 🔥 Smart address builder
      final parts = <String>{}; // Set → duplicate remove

      if (place.name?.trim().isNotEmpty ?? false) {
        parts.add(place.name!.trim()); // building / place name
      }

      if (place.street?.trim().isNotEmpty ?? false) {
        parts.add(place.street!.trim()); // street
      }

      if (place.subLocality?.trim().isNotEmpty ?? false) {
        parts.add(place.subLocality!.trim()); // sector / block / area
      }

      if (place.locality?.trim().isNotEmpty ?? false) {
        parts.add(place.locality!.trim()); // city
      }

      if (place.administrativeArea?.trim().isNotEmpty ?? false) {
        parts.add(place.administrativeArea!.trim()); // state
      }

      /// Optional: pincode bhi add kar sakte ho
      if (place.postalCode?.trim().isNotEmpty ?? false) {
        parts.add(place.postalCode!.trim());
      }

      return parts.join(", ");
    } catch (e) {
      return "Unknown location";
    }
  }

  /// ✅ Markers update
  void _updateMarkers() {
    markers.clear();

    if (pickupLatLng != null) {
      markers.add(
        Marker(
          markerId: const MarkerId("pickup"),
          position: pickupLatLng!,
          infoWindow: const InfoWindow(title: "Pickup"),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
        ),
      );
    }

    if (dropLatLng != null) {
      markers.add(
        Marker(
          markerId: const MarkerId("drop"),
          position: dropLatLng!,
          infoWindow: const InfoWindow(title: "Drop"),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueRed,
          ),
        ),
      );
    }
  }



  Future<void> getLatLngFromAddress(String address,
      {bool isPickup = true}) async {
    try {
      List<Location> locations = await locationFromAddress(address);

      if (locations.isNotEmpty) {
        final loc = locations.first;

        LatLng latLng = LatLng(loc.latitude, loc.longitude);

        if (isPickup) {
          pickupLatLng = latLng;
          pickupAddress = address;
        } else {
          dropLatLng = latLng;
          dropAddress = address;
        }

        _updateMarkers();

        /// 🔥 Route auto draw
        if (pickupLatLng != null && dropLatLng != null) {
          await drawRoute();
        }

        notifyListeners();
      }
    } catch (e) {
      print("Address error: $e");
    }
  }

  /// ✅ Route draw (Polyline + distance/time)
  Future<void> drawRoute() async {
    if (pickupLatLng == null || dropLatLng == null) return;

    isRouteLoading = true;
    notifyListeners();

    PolylinePoints polylinePoints = PolylinePoints();

    PolylineResult result =
    await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: googleApiKey,
      request: PolylineRequest(
        origin: PointLatLng(
            pickupLatLng!.latitude, pickupLatLng!.longitude),
        destination:
        PointLatLng(dropLatLng!.latitude, dropLatLng!.longitude),
        mode: TravelMode.driving,
      ),
    );

    if (result.points.isNotEmpty) {
      polylineCoordinates.clear();

      for (var point in result.points) {
        polylineCoordinates
            .add(LatLng(point.latitude, point.longitude));
      }
    }

    /// 🔥 Distance & Duration (approx)
    if (result.distanceTexts!.isNotEmpty) {
      distanceText = result.distanceTexts?.first;
    }

    if (result.durationTexts!.isNotEmpty) {
      durationText = result.durationTexts?.first;
    }

    /// ✅ Distance In Meter
    if (result.distanceValues != null &&
        result.distanceValues!.isNotEmpty) {

      distanceInMeters =
          result.distanceValues!.first.toDouble();

      /// 🔥 Fare Calculate
      calculateFare();
    }

    isRouteLoading = false;
    notifyListeners();
  }

  void setPickupUser(String name, String phone) {
    pickupName = name;
    pickupPhone = phone;
    notifyListeners();
  }

  void setDropUser(String name, String phone) {
    dropName = name;
    dropPhone = phone;
    notifyListeners();
  }

  Future<void> simulateDriverAccept() async {

    await Future.delayed(const Duration(seconds: 8));

    driverData = {
      "name": "Ravi Kumar",
      "phone": "9876543210",
      "vehicle": "Honda Shine",
      "vehicleNo": "UP14 AB 4587",
      "rating": "4.8"
    };

    bookingStatus = "accepted";

    notifyListeners();
  }


  /// ✅ Fare Calculation
  void calculateFare() {

    double km = distanceInKm;

    /// minimum fare
    const double bikeBaseFare = 40;
    const double miniBaseFare = 80;
    const double truckBaseFare = 150;

    /// per km charge
    const double bikePerKm = 8;
    const double miniPerKm = 14;
    const double truckPerKm = 22;

    bikeFare = bikeBaseFare + (km * bikePerKm);

    miniFare = miniBaseFare + (km * miniPerKm);

    truckFare = truckBaseFare + (km * truckPerKm);

    /// round off
    bikeFare = double.parse(bikeFare.toStringAsFixed(0));
    miniFare = double.parse(miniFare.toStringAsFixed(0));
    truckFare = double.parse(truckFare.toStringAsFixed(0));

    debugPrint("Calculate fare Bike... $bikeFare");
    debugPrint("Calculate fare Mini... $miniFare");
    debugPrint("Calculate fare Truck... $truckFare");

    notifyListeners();
  }


  void clearLocations() {

    pickupLatLng = null;
    dropLatLng = null;

    pickupAddress = "";
    dropAddress = "";

    distanceText = null;
    durationText = null;

    polylineCoordinates.clear();

    markers.clear();

    placePredictions.clear();

    selectedVehicleType = null;
    selectedTripType = null;
    isVehicleFlow = false;

    notifyListeners();
  }



}