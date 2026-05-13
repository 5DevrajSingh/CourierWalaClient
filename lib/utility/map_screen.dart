import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  LatLng? currentLatLng;
  GoogleMapController? _mapController;
  String address = "";

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  Future<void> _getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      currentLatLng = LatLng(position.latitude, position.longitude);
    });

    print("LAT: ${position.latitude}, LNG: ${position.longitude}");

    await _getAddress(position.latitude, position.longitude);
  }

  Future<void> _getAddress(double lat, double lng) async {
    try {
      List<Placemark> placemarks =
      await placemarkFromCoordinates(lat, lng);

      final place = placemarks.first;

      setState(() {
        address =
        "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
      });
    } catch (e) {
      setState(() {
        address = "Unable to fetch address";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: currentLatLng == null
          ? const Center(child: CircularProgressIndicator())
          : Stack(
        children: [
          /// 🗺️ Google Map
          SizedBox.expand(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: currentLatLng!,
                zoom: 16,
              ),
              onMapCreated: (GoogleMapController controller) {
                _mapController = controller;
              },
              markers: {
                Marker(
                  markerId: const MarkerId("current_location"),
                  position: currentLatLng!,
                ),
              },
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: true,
            ),
          ),

          /// 📍 Current Location Button
          Positioned(
            top: 50,
            right: 15,
            child: FloatingActionButton(
              onPressed: () {
                if (currentLatLng != null) {
                  _mapController?.animateCamera(
                    CameraUpdate.newLatLngZoom(
                        currentLatLng!, 16),
                  );
                }
              },
              child: const Icon(
                Icons.my_location,
                color: Colors.green,
              ),
            ),
          ),

          /// 📋 Bottom Sheet
          DraggableScrollableSheet(
            initialChildSize: 0.25,
            minChildSize: 0.15,
            maxChildSize: 0.4,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                ),
                child: ListView(
                  controller: scrollController,
                  children: [
                    /// 📍 Current Location Info
                    ListTile(
                      leading: const CircleAvatar(
                        child: Icon(
                          Icons.location_on,
                          color: Colors.green,
                        ),
                      ),
                      title: const Text("Current Location"),
                      subtitle: Text(
                        address.isEmpty
                            ? "Fetching address..."
                            : address,
                      ),
                    ),

                    const Divider(),

                    /// 🔗 Share Location
                    ListTile(
                      leading: const CircleAvatar(
                        child: Icon(
                          Icons.share,
                          color: Colors.green,
                        ),
                      ),
                      title: const Text("Share Current Location"),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}