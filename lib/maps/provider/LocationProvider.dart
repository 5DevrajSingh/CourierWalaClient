import 'package:courierwala/utility/AppStrings.dart';
import 'package:courierwala/utility/pref_service.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationProvider extends ChangeNotifier {

  LatLng? pickupLatLng;
  LatLng? dropLatLng;

  String pickupAddress = "";
  String subLocality = "";
  String locality = "";
  String administrativeArea = "";
  String postalCode = "";

  bool isRouteLoading = false;
  bool isSelectingPickup = true;

  Set<Marker> markers = {};

  String address = "";
  bool isLoading = false;
  String error = "";

  Future<void> getCurrentLocation() async {
    try {
      isLoading = true;
      error = "";
      notifyListeners();

      /// ✅ Check GPS service
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        error = "Location service is OFF";
        isLoading = false;
        notifyListeners();

        await Geolocator.openLocationSettings();
        return;
      }

      /// ✅ Check permission
      LocationPermission permission =
      await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        error = "Location permission denied";
        isLoading = false;
        notifyListeners();
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        error = "Location permission permanently denied";
        isLoading = false;
        notifyListeners();

        await Geolocator.openAppSettings();
        return;
      }

      /// ✅ Get current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      double lat = position.latitude;
      double lng = position.longitude;

      /// ✅ Current LatLng
      pickupLatLng = LatLng(lat, lng);

      /// ✅ Get address
      List<Placemark> placemarks =
      await placemarkFromCoordinates(lat, lng);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;

        final List<String> addressParts = [];

        void addIfValid(String? value) {
          if (value != null &&
              value.trim().isNotEmpty &&
              !addressParts.contains(value.trim())) {
            addressParts.add(value.trim());
          }
        }

        addIfValid(place.name);
        addIfValid(place.street);
        addIfValid(place.subLocality);
        addIfValid(place.locality);
        addIfValid(place.administrativeArea);
        addIfValid(place.postalCode);
        addIfValid(place.country);

        /// ✅ Separate values
        subLocality = place.subLocality ?? "";
        locality = place.locality ?? "";
        administrativeArea = place.administrativeArea ?? "";
        postalCode = place.postalCode ?? "";

        /// ✅ Final address
        address = addressParts.join(", ");

        pickupAddress = address;

        debugPrint(
          "📍 Current Location => $address | $lat , $lng",
        );

        /// ✅ Save local storage
        PrefService.setString(
          AppStrings.lastLocationAddress,
          address,
        );

        PrefService.setString(
          AppStrings.lastLat,
          lat.toString(),
        );

        PrefService.setString(
          AppStrings.lastLon,
          lng.toString(),
        );

      } else {
        address = "Location not found";
        pickupAddress = address;
      }

      /// ✅ Update marker
      _updateMarkers();

    } catch (e) {
      error = e.toString();
      address = "Failed to get location";

      debugPrint("❌ Location Error: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  /// ✅ Map tap se pickup/drop set
  Future<void> setLocationFromMap(LatLng latLng) async {
    String address = await getAddressFromLatLng(latLng);

    if (isSelectingPickup) {
      pickupLatLng = latLng;
      pickupAddress = address;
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

      if (placemarks.isEmpty) {
        return "Unknown location";
      }

      final place = placemarks.first;

      /// ✅ Clean unique address parts
      final List<String> addressParts = [];

      void addIfValid(String? value) {
        if (value != null &&
            value.trim().isNotEmpty &&
            !addressParts.contains(value.trim())) {
          addressParts.add(value.trim());
        }
      }

      addIfValid(place.name);
      addIfValid(place.street);
      addIfValid(place.subLocality);
      addIfValid(place.locality);
      addIfValid(place.administrativeArea);
      addIfValid(place.postalCode);
      addIfValid(place.country);

      /// ✅ Final Address
      String finalAddress = addressParts.join(", ");

      debugPrint("📍 Address: $finalAddress");

      return finalAddress;

    } catch (e) {
      debugPrint("❌ Geocoding Error: $e");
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
            BitmapDescriptor.hueRed,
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
        }

        _updateMarkers();

        /// 🔥 Route auto draw
        if (pickupLatLng != null && dropLatLng != null) {
          // await drawRoute();
        }

        notifyListeners();
      }
    } catch (e) {
      print("Address error: $e");
    }
  }

  void clearLocations() {

    pickupLatLng = null;
    dropLatLng = null;

    pickupAddress = "";




    markers.clear();



    notifyListeners();
  }
}