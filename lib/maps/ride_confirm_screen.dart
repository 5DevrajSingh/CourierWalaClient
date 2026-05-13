

import 'package:courierwala/database/orders_payment_dao.dart';
import 'package:courierwala/maps/MapScreenSecond.dart';
import 'package:courierwala/maps/provider/MapProvider.dart';
import 'package:courierwala/maps/provider/TripProvider.dart';
import 'package:courierwala/utility/AppStrings.dart';
import 'package:courierwala/utility/pref_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../AddPorter/order/order_page.dart';

import '../database/TripDao.dart';
import '../driver/DriverDetailsScreen.dart';
import '../driver/DriverSearchingBottomSheet.dart';
import '../utility/AppColors.dart';
class RideConfirmScreen extends StatefulWidget {
  final String vehicle;

  final MapProvider provider;

  const RideConfirmScreen({
    super.key,
    required this.vehicle,
    required this.provider,
  });

  @override
  State<RideConfirmScreen> createState() => _RideConfirmScreenState();
}

class _RideConfirmScreenState extends State<RideConfirmScreen> {

  String selectedVehicle = "";
  String fare = "";

  @override
  void initState() {
    super.initState();
    selectedVehicle = widget.vehicle;
  }



  @override
  Widget build(BuildContext context) {
    final mapProvider = Provider.of<MapProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Confirm Details",
          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ///  USER DETAILS
            _sectionCard(
              title: "User Details",
              trailing: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: Colors.grey.shade100,
                ),
                onPressed: () {
                  _showAddUserDialog(context);
                },
                child: const Text("Add"),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Name: ${PrefService.getString(AppStrings.userName)}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),),
                  Text("Phone: ${PrefService.getString(AppStrings.userPhone)}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
                  Text("Email: ${PrefService.getString(AppStrings.userEmail)}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
                ],
              ),
            ),
            //
            const SizedBox(height: 10),

            /// PICKUP DETAILS
            _sectionCard(
              title: "Pickup Details   📍",
              // trailing: TextButton(
              //   onPressed: () {
              //     // edit pickup
              //   },
              //   child: const Text("Edit"),
              // ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (mapProvider.pickupName.isNotEmpty)
                    Text("Name: ${mapProvider.pickupName}"),

                  if (mapProvider.pickupPhone.isNotEmpty)
                    Text("Phone: ${mapProvider.pickupPhone}"),

                    Text("Address: ${mapProvider.pickupAddress}"),



                ],
              ),
            ),

            const SizedBox(height: 10),

            ///  DROP DETAILS
            _sectionCard(
              title: "Drop Details   🏁",
              // trailing: TextButton(
              //   onPressed: () {
              //     // edit drop
              //   },
              //   child: const Text("Edit"),
              // ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (mapProvider.dropName.isNotEmpty)
                    Text("Name: ${mapProvider.dropName}"),

                  if (mapProvider.dropPhone.isNotEmpty)
                    Text("Phone: ${widget.provider.dropPhone}"),


                  Text("Address: ${mapProvider.dropAddress}"),
                  // Text("Lat: ${provider.dropLatLng?.latitude}"),
                  // Text("Lng: ${provider.dropLatLng?.longitude}"),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// VEHICLE + PRICE
            _sectionCard(
              title: "Vehicle",
                trailing: TextButton(
                  onPressed: () {

                    String tempSelectedVehicle = selectedVehicle;

                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (context) {

                        return StatefulBuilder(
                          builder: (context, bottomSheetSetState) {

                            return Container(
                              padding: const EdgeInsets.all(16),
                              height: 400,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  /// 🔹 Title
                                  const Text(
                                    "Select Vehicle",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 16),

                                  /// 🚴 Bike
                                  _vehicleTile(
                                    "Bike",
                                    "₹${widget.provider.bikeFare.toStringAsFixed(0)}",
                                    "bike",
                                    Image.asset(
                                      'assets/porter/bike.png',
                                      height: 100,
                                      width: 100,
                                    ),
                                    isSelected: tempSelectedVehicle == "bike",
                                    onTap: () {
                                      bottomSheetSetState(() {
                                        tempSelectedVehicle = "bike";
                                      });
                                    },
                                  ),

                                  /// 🚚 Mini
                                  _vehicleTile(
                                    "Mini",
                                    "₹${widget.provider.miniFare.toStringAsFixed(0)}",
                                    "mini",
                                    Image.asset(
                                      'assets/porter/truck.png',
                                      height: 100,
                                      width: 100,
                                    ),
                                    isSelected: tempSelectedVehicle == "mini",
                                    onTap: () {
                                      bottomSheetSetState(() {
                                        tempSelectedVehicle = "mini";
                                      });
                                    },
                                  ),

                                  /// 🚛 Truck
                                  _vehicleTile(
                                    "Truck",
                                    "₹${widget.provider.truckFare.toStringAsFixed(0)}",
                                    "truck",
                                    Image.asset(
                                      'assets/porter/truck1.png',
                                      height: 100,
                                      width: 100,
                                    ),
                                    isSelected: tempSelectedVehicle == "truck",
                                    onTap: () {
                                      bottomSheetSetState(() {
                                        tempSelectedVehicle = "truck";
                                      });
                                    },
                                  ),

                                  const Spacer(),

                                  /// ✅ Confirm Ride
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      minimumSize: const Size(
                                        double.infinity,
                                        50,
                                      ),
                                      backgroundColor: AppColors.buttonEnabled,
                                    ),
                                    onPressed: () {

                                      setState(() {
                                        selectedVehicle = tempSelectedVehicle;
                                      });

                                      Navigator.pop(context);
                                    },
                                    child: const Text(
                                      "Continue",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                  child: const Text("Change"),
                ),
              child: Consumer<MapProvider>(
                builder: (context, provider, child) {



                  String vehicle = widget.vehicle
                      .trim()
                      .toLowerCase();

                  /// normalize vehicle type
                  if (vehicle == "2 wheeler" ||
                      vehicle == "2_wheeler" ||
                      vehicle == "2wheeler") {

                    selectedVehicle = "bike";

                  } else if (vehicle == "trucks") {

                    selectedVehicle = "truck";

                  } else if(vehicle == "packers & movers"){

                    selectedVehicle = "mini";
                  }

                  /// fare check
                  switch (selectedVehicle) {

                    case "bike":
                      fare = provider.bikeFare.toStringAsFixed(0);
                      break;

                    case "mini":
                      fare = provider.miniFare.toStringAsFixed(0);
                      break;

                    case "truck":
                      fare = provider.truckFare.toStringAsFixed(0);
                      break;

                    default:
                      fare = "0";
                  }
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Text(
                        selectedVehicle.toUpperCase(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "₹ $fare",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            const Spacer(),

            /// CONFIRM BUTTON
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () async {

                final tripProvider = Provider.of<TripProvider>(context, listen: false,);
                /// SAVE COMPLETE TRIP

                /// SAVE COMPLETE TRIP
                await tripProvider.createTrip(

                  /// USER
                  bookingUserName: PrefService.getString(AppStrings.userName).toString(),

                  bookingUserPhone: PrefService.getString(AppStrings.userPhone).toString(),

                  bookingUserEmail: PrefService.getString(AppStrings.userEmail).toString(),

                  /// PICKUP
                  pickupAddress: mapProvider.pickupAddress,

                  pickupLat: mapProvider.pickupLatLng?.latitude ?? 0,

                  pickupLng: mapProvider.pickupLatLng?.longitude ?? 0,

                  pickupPersonName: mapProvider.pickupName,

                  pickupPersonPhone: mapProvider.pickupPhone,

                  /// DROP
                  dropAddress: mapProvider.dropAddress,

                  dropLat: mapProvider.dropLatLng?.latitude ?? 0,

                  dropLng: mapProvider.dropLatLng?.longitude ?? 0,

                  dropPersonName: mapProvider.dropName,

                  dropPersonPhone: mapProvider.dropPhone,

                  /// VEHICLE
                  vehicleType: selectedVehicle,

                  fare: fare,

                  /// TRIP
                  distance: mapProvider.distanceText ?? "",

                  duration: mapProvider.durationText ?? "",
                );

                /// CHECK DB DATA
                List<Map<String, dynamic>> trips =
                await TripDao().getTrips();

                debugPrint(
                  "ALL TRIPS => $trips",
                );

                /// start searching
                tripProvider.startSearchingDriver();

                /// show bottomsheet
                showModalBottomSheet(
                  context: context,
                  isDismissible: false,
                  enableDrag: false,
                  builder: (_) {
                    return  DriverSearchingBottomSheet(selectedVehicle: selectedVehicle, selectedFare: fare, pickAddress: mapProvider.pickupAddress,
                    dropAddress: mapProvider.dropAddress,);
                  },
                );

                /// wait until driver assigned
                while (!tripProvider.isDriverAssigned) {
                  await Future.delayed(const Duration(milliseconds: 300),);
                }

                /// close bottomsheet
                Navigator.pop(context);

                /// open driver screen
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) =>  DriverDetailsScreen(),),
                );
              },

              child: const Text("Confirm Booking", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w600),),
            )
          ],
        ),
      ),
    );
  }

  void _showAddUserDialog(BuildContext context) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();

    String selectedType = "pickup"; // default

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              title: const Text("Add User"),

              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  /// 🔘 Radio Buttons
                  Row(
                    children: [
                      Radio(
                        value: "pickup",
                        groupValue: selectedType,
                        onChanged: (value) {
                          setState(() {
                            selectedType = value!;
                          });
                        },
                      ),
                      const Text("Pickup"),

                      Radio(
                        value: "drop",
                        groupValue: selectedType,
                        onChanged: (value) {
                          setState(() {
                            selectedType = value!;
                          });
                        },
                      ),
                      const Text("Drop"),
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// 👤 Name
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      hintText: "User Name",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// 📞 Phone
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      hintText: "Phone Number",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),

              actions: [
                /// ❌ Cancel
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),

                /// ✅ Add Button
                ElevatedButton(
                  onPressed: () {

                    String name = nameController.text.trim();
                    String phone = phoneController.text.trim();

                    if (name.isEmpty || phone.isEmpty) return;

                    if (selectedType == "drop") {
                      widget.provider.setDropUser(name, phone);
                    } else {
                      widget.provider.setPickupUser(name, phone);
                    }

                    Navigator.pop(context);
                  },
                  child: const Text("Add"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _vehicleTile(
      String title,
      String price,
      String type,
      Image image, {
        required bool isSelected,
        required VoidCallback onTap,
      }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: isSelected
            ? Colors.green.shade50
            : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected
              ? Colors.green
              : Colors.grey.shade300,
          width: 1.5,
        ),
      ),
      child: ListTile(
        leading: SizedBox(
          width: 80,
          child: image,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(price),
        trailing: isSelected
            ? const Icon(
          Icons.check_circle,
          color: Colors.green,
        )
            : const Icon(Icons.radio_button_off),
        onTap: onTap,
      ),
    );
  }


  Widget _sectionCard({
    required String title,
    required Widget child,
    Widget? trailing,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 5,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              if (trailing != null) trailing,
            ],
          ),
          const SizedBox(height: 4),
          child,
        ],
      ),
    );
  }
}

