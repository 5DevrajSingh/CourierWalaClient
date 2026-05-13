
import 'package:courierwala/database/UserDao.dart';
import 'package:courierwala/driver/DriverDetailsScreen.dart';

import 'package:courierwala/maps/pickup_drop_screen.dart';
import 'package:courierwala/maps/provider/LocationProvider.dart';
import 'package:courierwala/maps/provider/TripProvider.dart';
import 'package:courierwala/utility/pref_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'dart:ui';




import '../maps/provider/MapProvider.dart';
import '../utility/AppStrings.dart';
import 'drop_location.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkData();

    Future.microtask(() async {

      await context
          .read<TripProvider>()
          .getAllOrders();

      await context
          .read<LocationProvider>()
          .getCurrentLocation();
    });

    // Future.microtask(() =>
    //     Provider.of<LocationProvider>(context, listen: false).getCurrentLocation());
  }

  void checkData() async {

    final users = await UserDao().getUsers();

    for (var user in users) {
      print(user);
    }
  }

  /// COMMON STATUS TEXT METHOD

  /// FIX 4
  /// getStatusText()

  /// COMMON STATUS TEXT METHOD

  String getStatusText(String status) {

    switch (status) {

      case "searching":
        return "Searching Driver";

      case "driver_assigned":
        return "Driver Assigned";

      case "driver_reached_pickup":
        return "Driver Reached Pickup";

      case "parcel_picked":
        return "Parcel Picked";

      case "going_to_drop":
        return "On The Way";

      case "driver_reached_drop":
        return "Reached Destination";

      case "parcel_delivered":
        return "Parcel Delivered";

      case "payment_success":
        return "Payment Done";

      case "completed":
        return "Completed";

      default:
        return "Pending";
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// PROFESSIONAL LOOK KE LIYE
      /// FloatingActionButton ki jagah ye bhi use kar sakte ho

      bottomNavigationBar:
      Consumer<TripProvider>(

        builder: (context, provider, child) {

          if (!provider.hasActiveOrder) {
            return const SizedBox();
          }

          final activeOrder = provider.activeOrder;

          if (activeOrder == null) {
            return const SizedBox();
          }

          return Container(

            margin: const EdgeInsets.all(14),

            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(

              color: Colors.black,

              borderRadius: BorderRadius.circular(18),

              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                ),
              ],
            ),

            child: InkWell(

              onTap: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DriverDetailsScreen(),
                  ),
                );
              },

              child: Row(
                children: [

                  Container(

                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.local_shipping,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        const Text(
                          "Your Order is Active",

                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(height: 3),

                        Text(
                          getStatusText(
                            activeOrder.rideStatus,
                          ),

                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white,
                    size: 16,
                  ),
                ],
              ),
            ),
          );
        },
      ),
      body: SafeArea(child: Stack(
        children: [

          /// 🔹 Background Image
          Positioned.fill(
            child: Image.asset(
              "assets/porter/home_bg.jpg",
              fit: BoxFit.cover,
            ),
          ),


          Positioned.fill(
            child: Container(
              color: Colors.white.withOpacity(0.75),
            ),
          ),


          SingleChildScrollView(
            child: Column(
              children: [

                const SizedBox(height: 60),

                ///  Pickup Card (Better UI)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: InkWell(
                    onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PickupDropScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 15,
                            spreadRadius: 2,
                            color: Colors.black12,
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.my_location, color: Colors.green),
                          SizedBox(width: 10),

                          Expanded(
                            child: Consumer<LocationProvider>(
                              builder: (context, locationProvider, child) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Pick up from",
                                      style: TextStyle(fontSize: 13),
                                    ),

                                    const SizedBox(height: 4),

                                    locationProvider.address.isEmpty
                                        ? Text("${PrefService.getString(AppStrings.lastLocationAddress)}",
                                      style: const TextStyle(fontSize: 13),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,)
                                        : Text(
                                      locationProvider.address,
                                      style: const TextStyle(fontSize: 13),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),

                          Icon(Icons.arrow_forward_ios, size: 16)
                        ],
                      )
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                ///  Grid (Modern Cards)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.2,
                    children: [
                      _buildNewCard(context,title: AppStrings.trucks ,image: "assets/porter/truck.png", onTap: () {
                        final provider = context.read<MapProvider>();
                        provider.setVehicleType(AppStrings.trucks,);
                        provider.setBookingFlow(true);
                        showCustomBottomSheet(context);

                      },),
                      _buildNewCard(context,title: AppStrings.twoWheeler ,image: "assets/porter/bike.png",onTap: () {
                        final provider = context.read<MapProvider>();
                        provider.setVehicleType(AppStrings.twoWheeler,);
                        provider.setBookingFlow(true);
                        showCustomBottomSheet(context);

                      },),
                      _buildNewCard(context,title: AppStrings.packMove ,image: "assets/porter/box.png",onTap: () {
                        final provider = context.read<MapProvider>();
                        provider.setVehicleType(AppStrings.packMove,);
                        provider.setBookingFlow(true);
                        showCustomBottomSheet(context);


                      },),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                ///  Announcement Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.blue.withOpacity(0.1),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.red,
                          radius: 10,
                          child: Text("1", style: TextStyle(fontSize: 10, color: Colors.white)),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text("Get a loader for heavy lifting!"),
                        ),
                        Icon(Icons.arrow_forward_ios, size: 14)
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                ///  Bottom Image WITH FADE
                Stack(
                  children: [
                    Image.asset(
                      "assets/porter/home_bg2.jpeg",
                      width: double.infinity,
                      height: 260,
                      fit: BoxFit.fill,
                    ),

                    ///  Fade overlay (top side)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white,
                              Colors.white.withOpacity(0.0),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),


              ],
            ),
          ),
        ],
      )),
    );
  }


  Widget _buildNewCard( BuildContext context, {
    required String title,
    required String image,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                color: Colors.blue.withOpacity(0.1),
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(image, height: 100),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 16,)
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }

  void showCustomBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(25),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              /// 🔹 DRAG HANDLE
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 15),

              /// 🔹 TITLE
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  AppStrings.chooseService,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 15),


              _serviceCard(
                context,
                title: AppStrings.withInCity,
                image: "assets/porter/vehical2.png",
                onTap: () {
                  final provider =
                  context.read<MapProvider>();

                  provider.setTripType(
                    AppStrings.withInCity,
                  );
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DropLocation()),
                  );
                },
              ),

              const SizedBox(height: 12),


              _serviceCard(
                context,
                title: AppStrings.outstation,
                image: "assets/porter/vehical1.png",
                onTap: () {
                  final provider =
                  context.read<MapProvider>();

                  provider.setTripType(
                    AppStrings.outstation,
                  );
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DropLocation()),
                  );
                },
              ),

              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Widget _serviceCard(BuildContext context,
      {required String title,
        required String image,
        required VoidCallback onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: onTap,
        child: Container(
          height: 100,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [

              /// 🔹 IMAGE
              Image.asset(
                image,
                height: 70,
                width: 90,
                fit: BoxFit.contain,
              ),

              const SizedBox(width: 10),

              /// 🔹 TITLE
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              /// 🔹 ARROW
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }





}