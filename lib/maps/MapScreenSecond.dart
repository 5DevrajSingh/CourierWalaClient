
import 'package:courierwala/utility/AppStrings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Mapscreensecond extends StatefulWidget {
  final double pickupLat;
  final double pickupLng;

  /// Optional drop
  final double? dropLat;
  final double? dropLng;

  const Mapscreensecond({
    super.key,
    required this.pickupLat,
    required this.pickupLng,
    this.dropLat,
    this.dropLng,
  });


  @override
  State<Mapscreensecond> createState() => _MapscreensecondState();
}

class _MapscreensecondState extends State<Mapscreensecond> {
  GoogleMapController? mapController;

  LatLng? dropLatLng;

  Set<Marker> markers = {};
  Set<Polyline> polylines = {};

  final String _googleApiKey = AppStrings.googleMapKey;

  @override
  void initState() {
    super.initState();

    /// Pickup marker
    _setPickupMarker();

    /// If drop already passed
    if (widget.dropLat != null && widget.dropLng != null) {
      dropLatLng = LatLng(widget.dropLat!, widget.dropLng!);
      _setDropMarker(dropLatLng!);
      _drawRoute();
    }
  }

  /// Pickup marker
  void _setPickupMarker() {
    markers.add(
      Marker(
        markerId: const MarkerId("pickup"),
        position: LatLng(widget.pickupLat, widget.pickupLng),
        infoWindow: const InfoWindow(title: "Pickup"),
      ),
    );
  }

  /// Drop marker
  void _setDropMarker(LatLng latLng) {
    markers.removeWhere((m) => m.markerId.value == "drop");

    markers.add(
      Marker(
        markerId: const MarkerId("drop"),
        position: latLng,
        infoWindow: const InfoWindow(title: "Drop"),
      ),
    );

    setState(() {});
  }

  /// Draw route
  Future<void> _drawRoute() async {
    if (dropLatLng == null) return;

    PolylinePoints polylinePoints = PolylinePoints();

    PolylineResult result =
    await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: _googleApiKey, // ✅ yahi use karo
      request: PolylineRequest(
        origin: PointLatLng(widget.pickupLat, widget.pickupLng),
        destination: PointLatLng(
          dropLatLng!.latitude,
          dropLatLng!.longitude,
        ),
        mode: TravelMode.driving,
      ),
    );

    if (result.points.isNotEmpty) {
      List<LatLng> routePoints = result.points
          .map((e) => LatLng(e.latitude, e.longitude))
          .toList();

      polylines.clear();

      polylines.add(
        Polyline(
          polylineId: const PolylineId("route"),
          points: routePoints,
          width: 5,
          color: Colors.blue,
        ),
      );

      setState(() {});
    } else {
      print("Error: ${result.errorMessage}");
    }
  }

  /// On map tap → set drop
  void _onMapTap(LatLng latLng) {
    if (dropLatLng == null) {
      dropLatLng = latLng;
      _setDropMarker(latLng);
      _drawRoute();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Map Route")),

      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(widget.pickupLat, widget.pickupLng),
          zoom: 14,
        ),
        onMapCreated: (controller) {
          mapController = controller;
        },
        markers: markers,
        polylines: polylines,
        onTap: _onMapTap,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
      ),
    );
  }
}
