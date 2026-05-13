import 'package:courierwala/maps/provider/MapProvider.dart';
import 'package:courierwala/maps/ride_confirm_screen.dart';
import 'package:courierwala/utility/map_screen.dart';
import 'package:courierwala/utility/pref_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../database/AddressDao.dart';
import '../maps/vehicle_selection_sheet.dart';
import '../model/AddressModel.dart';
import '../utility/AppStrings.dart';

class DropLocation extends StatefulWidget {
  const DropLocation({super.key});

  @override
  State<DropLocation> createState() => _DropLocationState();
}

class _DropLocationState extends State<DropLocation> {
  GoogleMapController? mapController;
  final TextEditingController pickupController = TextEditingController();
  final TextEditingController dropController = TextEditingController();

  List<AddressModel> addressList = [];
  String? selectedSavedAddress;
  FocusNode pickupFocus = FocusNode();
  FocusNode dropFocus = FocusNode();

  bool showMapView = false;
  bool isSelectingOnMap = false;


  @override
  void initState() {
    super.initState();

    loadAddresses();

    Future.delayed(const Duration(milliseconds: 300), () {
      FocusScope.of(context).requestFocus(dropFocus);

      context.read<MapProvider>().isSelectingPickup = false;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {

      final provider =
      Provider.of<MapProvider>(context, listen: false);

      String lastAddress =
      PrefService.getString(
        AppStrings.lastLocationAddress,
      ).toString();

      /// DEFAULT PICKUP ADDRESS
      selectedSavedAddress = lastAddress;

      /// GET PICKUP LAT LNG + MARKER
      await provider.getLatLngFromAddress(
        lastAddress,
        isPickup: true,
      );

      /// 🔥 IMPORTANT
      provider.notifyListeners();

      setState(() {});
    });
  }

  /// COMMON METHOD
  Future<void> showBothLocations(
      MapProvider provider,
      ) async {

    if (provider.pickupLatLng != null &&
        provider.dropLatLng != null) {

      LatLngBounds bounds = LatLngBounds(
        southwest: LatLng(
          provider.pickupLatLng!.latitude <
              provider.dropLatLng!.latitude
              ? provider.pickupLatLng!.latitude
              : provider.dropLatLng!.latitude,

          provider.pickupLatLng!.longitude <
              provider.dropLatLng!.longitude
              ? provider.pickupLatLng!.longitude
              : provider.dropLatLng!.longitude,
        ),

        northeast: LatLng(
          provider.pickupLatLng!.latitude >
              provider.dropLatLng!.latitude
              ? provider.pickupLatLng!.latitude
              : provider.dropLatLng!.latitude,

          provider.pickupLatLng!.longitude >
              provider.dropLatLng!.longitude
              ? provider.pickupLatLng!.longitude
              : provider.dropLatLng!.longitude,
        ),
      );

      mapController?.animateCamera(
        CameraUpdate.newLatLngBounds(bounds, 80),
      );
    }
  }

  Future<void> loadAddresses() async {
    final dao = AddressDao();

    addressList =
    await dao.getAllAddresses(userId: 1);

    setState(() {});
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
      backgroundColor: const Color(0xFFF1F4F9),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Consumer<MapProvider>(
          builder: (context, provider, child){
            return SingleChildScrollView(
              child: Column(
                children: [

                  /// 🔹 TOP BAR + CARD
                  Stack(
                    children: [

                      /// BACK BUTTON
                      Positioned(
                        top: 10,
                        left: 10,
                        child: InkWell(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(Icons.arrow_back),
                        ),
                      ),

                      /// MAIN CARD
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 40, 10, 0),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 10,
                              )
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              /// 🔹 LEFT ICON LINE
                              Column(
                                children: [
                                  SizedBox(height: 15,),
                                  Icon(Icons.circle, size: 10, color: Colors.green),
                                  Container(
                                    height: 60,
                                    width: 1,
                                    color: Colors.grey.shade300,
                                  ),
                                  Icon(Icons.location_on, size: 16, color: Colors.red),
                                ],
                              ),

                              const SizedBox(width: 10),

                              /// 🔹 TEXT + INPUT
                              Expanded(
                                child: Column(
                                  children: [

                                    /// PICKUP
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children:  [
                                                Text(
                                                  "${PrefService.getString(AppStrings.userName)} • ${PrefService.getString(AppStrings.userPhone)}",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                SizedBox(height: 2),
                                                Text(
                                                  selectedSavedAddress ??
                                                      "${PrefService.getString(AppStrings.lastLocationAddress)}",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          PopupMenuButton<AddressModel>(
                                            padding: EdgeInsets.zero,

                                            constraints: const BoxConstraints(
                                              minWidth: 250,
                                            ),

                                            position: PopupMenuPosition.under,

                                            offset: const Offset(0, 10), // 👈 TOP MARGIN / GAP

                                            icon: const Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              size: 14,
                                            ),

                                            onSelected: (value) async {

                                              selectedSavedAddress =
                                                  value.addressLine ?? "";

                                              setState(() {});

                                              /// UPDATE PICKUP
                                              await provider.getLatLngFromAddress(
                                                value.addressLine ?? "",
                                                isPickup: true,
                                              );

                                              /// DRAW ROUTE IF DROP EXISTS
                                              if (provider.dropLatLng != null) {
                                                await provider.drawRoute();
                                              }

                                              /// AUTO SHOW BOTH
                                              await showBothLocations(provider);
                                            },

                                            itemBuilder: (context) {
                                              return addressList.map((address) {
                                                return PopupMenuItem<AddressModel>(
                                                  value: address,
                                                  child: Text(
                                                    address.addressLine ?? "",
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                );
                                              }).toList();
                                            },
                                          )
                                        ],
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    /// DROP INPUT
                                    Row(
                                      children: [

                                        /// INPUT FIELD
                                        Expanded(
                                          child: Container(
                                            height: 45,
                                            decoration: BoxDecoration(
                                              border: Border.all(color: Colors.blue),
                                              borderRadius: BorderRadius.circular(10),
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

                                                    await provider.getLatLngFromAddress(
                                                      value,
                                                      isPickup: false,
                                                    );

                                                    dropController.text =
                                                        provider.dropAddress;

                                                    dropController.selection =
                                                        TextSelection.fromPosition(
                                                          TextPosition(
                                                            offset: dropController.text.length,
                                                          ),
                                                        );

                                                    FocusScope.of(context).unfocus();

                                                    /// SHOW BOTH
                                                    await showBothLocations(provider);
                                                  },

                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                  ),

                                                  decoration: InputDecoration(
                                                    border: InputBorder.none,

                                                    hintText: "Enter drop location",

                                                    hintStyle: TextStyle(
                                                      color: Colors.grey.shade600,
                                                      fontSize: 13,
                                                    ),

                                                    suffixIcon: dropController.text.isNotEmpty
                                                        ? IconButton(
                                                      icon: const Icon(
                                                        Icons.close,
                                                        size: 18,
                                                      ),

                                                      onPressed: () {
                                                        dropController.clear();

                                                        provider.dropAddress = "";
                                                        provider.dropLatLng = null;

                                                        provider.polylineCoordinates.clear();

                                                        provider.placePredictions = [];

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
                                          ),
                                        ),

                                        const SizedBox(width: 10),

                                        // /// PLUS BUTTON
                                        // Container(
                                        //   height: 45,
                                        //   width: 45,
                                        //   decoration: BoxDecoration(
                                        //     color: Colors.grey.shade200,
                                        //     shape: BoxShape.circle,
                                        //   ),
                                        //   child: const Icon(Icons.add),
                                        // ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  // const SizedBox(height: 20),

                  /// 🔹 SELECT ON MAP
                  if (!showMapView)
                    InkWell(
                      onTap: () async {

                        FocusScope.of(context).unfocus();
                        setState(() {
                          showMapView = true;
                          isSelectingOnMap = true;
                        });

                        /// MAP WILL SELECT DROP
                        provider.isSelectingPickup = false;

                        /// DEFAULT CAMERA
                        if (provider.pickupLatLng != null) {

                          mapController?.animateCamera(
                            CameraUpdate.newLatLngZoom(
                              provider.pickupLatLng!,
                              15,
                            ),
                          );
                        }
                      },

                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                        color: Colors.grey.shade100,
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          children: const [
                            Icon(
                              Icons.location_on_outlined,
                              color: Colors.blue,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Select on map",
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  /// Places list
                  if (provider.placePredictions.isNotEmpty)
                    Container(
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

                              /// DROP SELECT
                              dropController.text = address;

                              await provider.getLatLngFromAddress(
                                address,
                                isPickup: false,
                              );
                              showMapView = true;
                              isSelectingOnMap = false;

                              setState(() {});
                              /// CLEAR LIST
                              provider.placePredictions = [];

                              provider.notifyListeners();

                              /// SHOW BOTH
                              await showBothLocations(provider);
                            },
                            // onTap: () async {
                            //   final address = place["description"];
                            //
                            //   if (provider.isSelectingPickup) {
                            //     /// 📍 Pickup select
                            //     pickupController.text = address;
                            //
                            //     await provider.getLatLngFromAddress(address, isPickup: true);
                            //
                            //     if (provider.pickupLatLng != null) {
                            //       mapController?.animateCamera(
                            //         CameraUpdate.newLatLngZoom(provider.pickupLatLng!, 15),
                            //       );
                            //     }
                            //   } else {
                            //     /// 🏁 Drop select
                            //     dropController.text = address;
                            //
                            //     await provider.getLatLngFromAddress(address, isPickup: false);
                            //
                            //     if (provider.dropLatLng != null) {
                            //       mapController?.animateCamera(
                            //         CameraUpdate.newLatLngZoom(provider.dropLatLng!, 15),
                            //       );
                            //     }
                            //   }
                            //
                            //   /// 🔥 clear list
                            //   provider.placePredictions = [];
                            //   provider.notifyListeners();
                            // },
                          );
                        },
                      ),
                    ),

                  if (showMapView)
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.72,

                      child: Stack(
                        children: [

                          /// GOOGLE MAP
                          GoogleMap(
                            gestureRecognizers: {
                              Factory<OneSequenceGestureRecognizer>(
                                    () => EagerGestureRecognizer(),
                              ),
                            },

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

                                await showBothLocations(provider);
                              }

                              /// CAMERA UPDATE
                              mapController?.animateCamera(
                                CameraUpdate.newLatLng(latLng),
                              );

                              /// UPDATE TEXTFIELDS
                              if (provider.isSelectingPickup) {

                                pickupController.text =
                                    provider.pickupAddress;

                              } else {

                                dropController.text =
                                    provider.dropAddress;
                              }
                            },
                            onMapCreated: (controller) {
                              mapController = controller;
                            },
                          ),

                          /// CONFIRM BUTTON
                          if (provider.pickupLatLng != null && provider.dropLatLng != null)
                            Positioned(
                              bottom: 50,
                              left: 50,
                              right: 60,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(double.infinity, 50),
                                    backgroundColor: Colors.grey.shade100
                                ),
                                onPressed: () async{
                                  await provider.drawRoute();
                                  debugPrint("UserSelection data check...   ${provider.selectedTripType} Selected Vehical type ${provider.selectedVehicleType}");
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => RideConfirmScreen(
                                        vehicle: provider.selectedVehicleType.toString(),
                                        provider: provider,
                                      ),
                                    ),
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
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          },
        )
      ),
    );
  }

}
