import 'package:courierwala/maps/provider/MapProvider.dart';
import 'package:courierwala/maps/vehicle_selection_sheet.dart';
import 'package:courierwala/utility/AppStrings.dart';
import 'package:courierwala/utility/pref_service.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';


class PickupDropScreen extends StatefulWidget {
  const PickupDropScreen({super.key});

  @override
  State<PickupDropScreen> createState() => _PickupDropScreenState();
}

class _PickupDropScreenState extends State<PickupDropScreen> {
  GoogleMapController? mapController;

  final TextEditingController pickupController = TextEditingController();
  final TextEditingController dropController = TextEditingController();

  FocusNode pickupFocus = FocusNode();
  FocusNode dropFocus = FocusNode();

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 300), () {
      FocusScope.of(context).requestFocus(dropFocus);

      /// 🔥 IMPORTANT LINE (missing thi)
      context.read<MapProvider>().isSelectingPickup = false;
    });

    Future.microtask(() async {
      final provider = context.read<MapProvider>();
      await provider.getCurrentLocation();

      pickupController.text = provider.pickupAddress;

      if (provider.pickupLatLng != null) {
        mapController?.animateCamera(
          CameraUpdate.newLatLngZoom(provider.pickupLatLng!, 15),
        );
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final provider = context.read<MapProvider>();

    pickupController.text = provider.pickupAddress;
    dropController.text = provider.dropAddress;
  }

  @override
  void dispose() {

    context.read<MapProvider>().clearLocations();

    pickupController.dispose();
    dropController.dispose();

    pickupFocus.dispose();
    dropFocus.dispose();

    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<MapProvider>(
        builder: (context, provider, child) {
          return Stack(
            children: [

              /// 🗺️ Google Map
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: provider.pickupLatLng ??
                      const LatLng(28.6139, 77.2090),
                  zoom: 14,
                ),
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                markers: provider.markers,
                polylines: {
                  Polyline(
                    polylineId: const PolylineId("route"),
                    points: provider.polylineCoordinates,
                    width: 5,
                    color: Colors.blue,
                  ),
                },
                onTap: (latLng) async {

                  /// CLEAR OLD ROUTE
                  provider.polylineCoordinates.clear();

                  /// CLOSE KEYBOARD
                  FocusScope.of(context).unfocus();

                  provider.distanceText = null;
                  provider.durationText = null;

                  provider.notifyListeners();

                  /// UPDATE LOCATION
                  await provider.setLocationFromMap(latLng);

                  /// DRAW NEW ROUTE
                  if (provider.pickupLatLng != null &&
                      provider.dropLatLng != null) {

                    await provider.drawRoute();

                    // await showBothLocations(provider);
                  }

                  /// CAMERA UPDATE
                  mapController?.animateCamera(
                    CameraUpdate.newLatLng(latLng),
                  );

                  /// UPDATE TEXTFIELDS
                  if (provider.isSelectingPickup) {

                    pickupController.text = provider.pickupAddress;

                  } else {

                    dropController.text = provider.dropAddress;
                  }
                },
                onMapCreated: (controller) {
                  mapController = controller;
                },
              ),

              /// 🔝 Top Search Card
              Positioned(
                top: 30,
                left: 10,
                right: 10,
                child: Column(
                  children: [

                    /// 📍 Pickup
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: TextField(
                        controller: pickupController,
                        focusNode: pickupFocus,
                        onTap: () {
                          provider.isSelectingPickup = true;
                        },

                        /// 🔥 typing search (optional)
                        onChanged: (value) {
                          provider.isSelectingPickup = true; // 🔥 IMPORTANT
                          provider.searchPlaces(value);
                        },

                        /// 🔥 manual enter support
                        onSubmitted: (value) async {
                          await provider.getLatLngFromAddress(value);

                          pickupController.text = provider.pickupAddress;

                          if (provider.pickupLatLng != null) {
                            mapController?.animateCamera(
                              CameraUpdate.newLatLngZoom(provider.pickupLatLng!, 15),
                            );
                          }
                        },

                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),

                        decoration: InputDecoration(
                          border: InputBorder.none,

                          /// 📍 Left icon (green dot)
                          prefixIcon: const Icon(
                            Icons.my_location,
                            color: Colors.green,
                          ),

                          /// 🔥 Hint / Current Location
                          hintText: provider.pickupAddress.isNotEmpty
                              ? provider.pickupAddress
                              : "${PrefService.getString(AppStrings.lastLocationAddress)}",

                          hintStyle: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                          ),

                          ///  Clear button
                          suffixIcon: pickupController.text.isNotEmpty
                              ? IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () {
                              pickupController.clear();
                              provider.pickupAddress = "";
                              provider.pickupLatLng = null;
                              provider.notifyListeners();
                            },
                          )
                              : null,

                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 10,
                          ),
                        ),
                      ),
                    ),

                    const Divider(),

                    /// 🏁 Drop
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: Consumer<MapProvider>(
                        builder: (context, provider, child) {
                          return TextField(
                            controller: dropController,
                            focusNode: dropFocus,

                            onTap: () {
                              provider.isSelectingPickup = false;
                            },

                            onChanged: (value) {
                              provider.isSelectingPickup = false;
                              provider.searchPlaces(value);
                            },

                            onSubmitted: (value) async {
                              await provider.getLatLngFromAddress(value, isPickup: false);

                              dropController.text = provider.dropAddress;

                              dropController.selection = TextSelection.fromPosition(
                                TextPosition(offset: dropController.text.length),
                              );

                              FocusScope.of(context).requestFocus(dropFocus);

                              if (provider.dropLatLng != null) {
                                mapController?.animateCamera(
                                  CameraUpdate.newLatLngZoom(provider.dropLatLng!, 15),
                                );
                              }
                            },

                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),

                            decoration: InputDecoration(
                              border: InputBorder.none,

                              prefixIcon: const Icon(
                                Icons.location_on,
                                color: Colors.red,
                              ),

                              hintText: "Enter drop location",

                              hintStyle: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 13,
                              ),

                              suffixIcon: dropController.text.isNotEmpty
                                  ? IconButton(
                                icon: const Icon(Icons.close, size: 18),
                                onPressed: () {
                                  dropController.clear();
                                  provider.dropAddress = "";
                                  provider.dropLatLng = null;
                                  provider.polylineCoordinates.clear();
                                  provider.notifyListeners();
                                },
                              )
                                  : null,

                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 10,
                              ),
                            ),
                          );
                        },
                      ),
                    )
                  ],
                )
              ),

              /// 🔽 Bottom Button
              if (provider.pickupLatLng != null && provider.dropLatLng != null)
                Positioned(
                  bottom: 10,
                  left: 40,
                  right: 60,
                  child: Column(
                    children: [


                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          backgroundColor: Colors.grey.shade100
                        ),
                        onPressed: () async{
                          await provider.drawRoute();
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                            ),
                            builder: (context) {
                              return VehicleSelectionSheet(provider: provider);
                            },
                          );
                        },
                        child: Column(
                          children: [
                            const Text("Location Confirm",  style: const TextStyle(fontSize: 16)),

                            if (provider.distanceText != null)
                              Text("Distance: ${provider.distanceText} | Time: ${provider.durationText}",
                                style: const TextStyle(fontSize: 10),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              /// Places list
              if (provider.placePredictions.isNotEmpty)
                Positioned(
                  top: 190,
                  left: 15,
                  right: 15,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 6),
                      ],
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: provider.placePredictions.length,
                      itemBuilder: (context, index) {
                        final place = provider.placePredictions[index];

                        return ListTile(
                          leading: const Icon(Icons.location_on),
                          title: Text(place["description"]),
                          onTap: () async {
                            final address = place["description"];

                            if (provider.isSelectingPickup) {
                              /// 📍 Pickup select
                              pickupController.text = address;

                              await provider.getLatLngFromAddress(address, isPickup: true);

                              if (provider.pickupLatLng != null) {
                                mapController?.animateCamera(
                                  CameraUpdate.newLatLngZoom(provider.pickupLatLng!, 15),
                                );
                              }
                            } else {
                              /// 🏁 Drop select
                              dropController.text = address;

                              await provider.getLatLngFromAddress(address, isPickup: false);

                              if (provider.dropLatLng != null) {
                                mapController?.animateCamera(
                                  CameraUpdate.newLatLngZoom(provider.dropLatLng!, 15),
                                );
                              }
                            }

                            /// 🔥 clear list
                            provider.placePredictions = [];
                            provider.notifyListeners();
                          },
                        );
                      },
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}