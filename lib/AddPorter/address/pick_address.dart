

import 'package:courierwala/maps/provider/LocationProvider.dart';
import 'package:courierwala/model/AddressModel.dart';
import 'package:courierwala/utility/AppStrings.dart';
import 'package:courierwala/utility/pref_service.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../database/AddressDao.dart';
import '../../maps/provider/MapProvider.dart';



class PickAddress extends StatefulWidget {
  const PickAddress({super.key});

  @override
  State<PickAddress> createState() => _PickAddressState();
}

class _PickAddressState extends State<PickAddress> {

  GoogleMapController? mapController;

  final TextEditingController pickupController = TextEditingController();

  List<AddressModel> addressList = [];
  final TextEditingController addressController = TextEditingController();
  final TextEditingController nameController = TextEditingController(text: PrefService.getString(AppStrings.userName));
  final TextEditingController mobileController = TextEditingController(text: PrefService.getString(AppStrings.userPhone));



  String selectedTag = "Home";

  bool useMyNumber = false;


  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      addAddressBottomSheet(context);
    });

    Future.microtask(() async {
      final provider = context.read<LocationProvider>();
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
  void dispose() {

    context.read<MapProvider>().clearLocations();

    pickupController.dispose();


    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFf1f4f9),
      body: Consumer<LocationProvider>(
        builder: (context, provider, child){
          return SafeArea(child: Stack(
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
                onTap: (latLng) async {

                  provider.notifyListeners();

                  /// UPDATE LOCATION
                  await provider.setLocationFromMap(latLng);


                  /// CAMERA UPDATE
                  mapController?.animateCamera(
                    CameraUpdate.newLatLng(latLng),
                  );

                  /// UPDATE TEXTFIELDS
                  if (provider.isSelectingPickup) {

                    pickupController.text = provider.pickupAddress;

                    await Future.delayed(const Duration(milliseconds: 900));
                    addAddressBottomSheet(context);

                  }

                },

                onMapCreated: (controller) {
                  mapController = controller;
                },
              ),

              Positioned(
                top: 10,
                left: 10,
                child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50)
                    ),
                    child: InkWell(
                      onTap: (){
                        Navigator.of(context).pop();
                      },
                      child: Center(
                        child: Icon(Icons.arrow_back, color: Colors.black,),
                      ),
                    )
                ),
              ),

            ],
          ));
        },
      ),
    );
  }


  void addAddressBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return DraggableScrollableSheet(
              initialChildSize: 0.40, // 🔥 Half open
              minChildSize: 0.40,
              maxChildSize: 0.95,
              expand: false,
              builder: (context, scrollController) {
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                  ),
                  child: Consumer<LocationProvider>(
                    builder: (context, provider, child) {
                      return SingleChildScrollView(
                        controller: scrollController,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            /// 🔹 DRAG HANDLE
                            Center(
                              child: Container(
                                width: 40,
                                height: 5,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            /// 📍 LOCATION
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  color: Colors.green,
                                ),

                                const SizedBox(width: 8),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [

                                      Text(
                                        provider.locality,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),

                                      Text(
                                        "${provider.administrativeArea}, ${provider.postalCode}",
                                        style: const TextStyle(
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 15),

                            /// 🏠 ADDRESS FIELD
                            textField(
                              "House / Apartment / Shop",
                              controller: pickupController,
                            ),

                            /// 👤 NAME
                            textField(
                              "Sender's Name",
                              controller: nameController,
                            ),

                            /// 📱 MOBILE
                            textField(
                              "Sender's Mobile number",
                              controller: mobileController,
                            ),

                            const SizedBox(height: 10),

                            /// ☑ CHECKBOX
                            Row(
                              children: [

                                Checkbox(
                                  value: useMyNumber,

                                  onChanged: (value) {

                                    setModalState(() {

                                      useMyNumber = value ?? false;

                                      /// ✅ Auto fill number
                                      if (useMyNumber) {

                                        mobileController.text =
                                            PrefService.getString(
                                              AppStrings.userPhone,
                                            ).toString();

                                      }

                                      /// ❌ Don't clear automatically
                                      /// User ka typed number safe rahega
                                    });
                                  },
                                ),

                                Expanded(
                                  child: GestureDetector(

                                    onTap: () {

                                      setModalState(() {

                                        useMyNumber = !useMyNumber;

                                        if (useMyNumber) {

                                          mobileController.text =
                                              PrefService.getString(
                                                AppStrings.userPhone,
                                              ).toString();
                                        }
                                      });
                                    },

                                    child: Text(
                                      "Use my mobile number : "
                                          "${PrefService.getString(AppStrings.userPhone)}",
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            /// 🏷 SAVE AS
                            const Text(
                              "Save as (optional)",
                              style: TextStyle(
                                color: Colors.grey,
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// 🔥 DYNAMIC TAGS
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [

                                buildTagButton(
                                  icon: Icons.home,
                                  label: "Home",
                                  setModalState: setModalState,
                                ),

                                buildTagButton(
                                  icon: Icons.store,
                                  label: "Shop",
                                  setModalState: setModalState,
                                ),

                                buildTagButton(
                                  icon: Icons.favorite,
                                  label: "Other",
                                  setModalState: setModalState,
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            /// 🔵 BUTTON
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  backgroundColor: Colors.blueAccent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(10),
                                  ),
                                ),

                                onPressed: () async {

                                  final dao = AddressDao();

                                  Map<String, dynamic> data = {
                                    "userId": 1,
                                    "addressLine":
                                    pickupController.text,

                                    "city":
                                    provider.locality,

                                    "state":
                                    provider.administrativeArea,

                                    "pincode":
                                    provider.postalCode,

                                    "type":
                                    selectedTag,

                                    "isDefault": 0,
                                  };

                                  await dao.insertAddress(data);

                                  List<AddressModel> updatedList =
                                  await dao.getAllAddresses(
                                    userId: 1,
                                  );

                                  Navigator.pop(context);

                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/savedAddress',
                                    arguments: updatedList,
                                  );
                                },

                                child: const Text(
                                  "Confirm And Proceed",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget buildTagButton({
    required IconData icon,
    required String label,
    required Function(void Function()) setModalState,
  }) {
    bool isSelected = selectedTag == label;

    return GestureDetector(
      onTap: () {
        setModalState(() {
          selectedTag = label;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color: isSelected
              ? Colors.blueAccent
              : Colors.grey.shade200,

          borderRadius: BorderRadius.circular(30),
        ),

        child: Row(
          children: [

            Icon(
              icon,
              color:
              isSelected ? Colors.white : Colors.black,
            ),

            const SizedBox(width: 6),

            Text(
              label,
              style: TextStyle(
                color:
                isSelected ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget textField(String hint, {TextEditingController? controller}) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
  Widget tagButton(IconData icon, String text) {
    return Container(
      width: 100,
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 5),
          Text(text),
        ],
      ),
    );
  }
}

