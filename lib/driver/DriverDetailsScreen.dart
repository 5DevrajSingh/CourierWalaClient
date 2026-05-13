import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../maps/provider/TripProvider.dart';

class DriverDetailsScreen extends StatefulWidget {

  const DriverDetailsScreen({
    super.key,
  });

  @override
  State<DriverDetailsScreen> createState() =>
      _DriverDetailsScreenState();
}

class _DriverDetailsScreenState
    extends State<DriverDetailsScreen> {

  @override
  void initState() {

    super.initState();

    Future.microtask(() async {

      final tripProvider =
      Provider.of<TripProvider>(
        context,
        listen: false,
      );

      /// DRIVER DETAILS

      if (tripProvider.driverName.isEmpty) {

        await tripProvider.updateDriverDetails(

          driverName: "Rahul Kumar",

          driverPhone: "9876543210",

          driverVehicleNo: "UP16AB1234",

          driverRating: "4.8",
        );
      }

      /// START FLOW ONLY ONCE

      if (
      tripProvider.rideStatus ==
          "driver_assigned"
      ) {

        tripProvider.simulateRideFlow();
      }
    });
  }

  Color getStatusColor(String status) {

    switch (status) {

      case "completed":
      case "payment_success":
      case "parcel_delivered":
        return Colors.green;

      case "cancelled":
        return Colors.red;

      default:
        return Colors.blue;
    }
  }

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
        return "Payment Successful";

      case "completed":
        return "Order Completed";

      case "cancelled":
        return "Order Cancelled";

      default:
        return "Pending";
    }
  }

  @override
  Widget build(BuildContext context) {

    final provider =
    Provider.of<TripProvider>(context);

    return Scaffold(

      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(

        elevation: 0,

        backgroundColor: Colors.white,

        foregroundColor: Colors.black,

        title: const Text(
          "Track Order",

          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            /// =================================================
            /// STATUS CARD
            /// =================================================

            Container(

              width: double.infinity,

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(

                color: getStatusColor(
                  provider.rideStatus,
                ).withOpacity(0.1),

                borderRadius:
                BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  Container(

                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(

                      color: getStatusColor(
                        provider.rideStatus,
                      ),

                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.local_shipping,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    getStatusText(
                      provider.rideStatus,
                    ),

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,

                      color: getStatusColor(
                        provider.rideStatus,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(

                    "Your parcel delivery is currently active.",

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// =================================================
            /// DRIVER CARD
            /// =================================================

            Container(

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius:
                BorderRadius.circular(20),

                boxShadow: [

                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Row(
                children: [

                  CircleAvatar(

                    radius: 32,

                    backgroundColor:
                    Colors.blue.shade100,

                    child: const Icon(
                      Icons.person,
                      size: 34,
                      color: Colors.blue,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(

                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(
                          provider.driverName,

                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          provider.driverVehicleNumber,

                          style: TextStyle(
                            color:
                            Colors.grey.shade700,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Row(
                          children: [

                            const Icon(
                              Icons.star,
                              size: 18,
                              color: Colors.orange,
                            ),

                            const SizedBox(width: 4),

                            Text(
                              provider.driverRating,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  InkWell(

                    onTap: () {},

                    child: Container(

                      padding:
                      const EdgeInsets.all(12),

                      decoration: BoxDecoration(

                        color:
                        Colors.green.shade50,

                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.call,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// =================================================
            /// TRACKING TIMELINE
            /// =================================================

            Container(

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius:
                BorderRadius.circular(20),

                boxShadow: [

                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Column(
                children: [

                  _timelineTile(

                    title: "Pickup",

                    subtitle:
                    provider.pickupAddress,

                    icon: Icons.radio_button_checked,

                    color: Colors.green,
                  ),

                  _line(),

                  _timelineTile(

                    title: "On The Way",

                    subtitle:
                    "Driver is heading to destination",

                    icon: Icons.local_shipping,

                    color: Colors.blue,
                  ),

                  _line(),

                  _timelineTile(

                    title: "Drop",

                    subtitle:
                    provider.dropAddress,

                    icon: Icons.location_on,

                    color: Colors.red,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// =================================================
            /// ORDER DETAILS
            /// =================================================

            Container(

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius:
                BorderRadius.circular(20),

                boxShadow: [

                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Column(
                children: [

                  _infoRow(
                    "Vehicle",
                    provider.vehicleType,
                  ),

                  const Divider(height: 24),

                  _infoRow(
                    "Distance",
                    provider.distance,
                  ),

                  const Divider(height: 24),

                  _infoRow(
                    "Duration",
                    provider.duration,
                  ),

                  const Divider(height: 24),

                  _infoRow(
                    "Fare",
                    "₹${provider.fare}",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// =================================================
            /// SUPPORT BUTTON
            /// =================================================

            SizedBox(

              width: double.infinity,
              height: 54,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(

                  backgroundColor: Colors.black,

                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(16),
                  ),
                ),

                onPressed: () {},

                child: const Text(

                  "Support",

                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timelineTile({

    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,

  }) {

    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        CircleAvatar(

          radius: 18,

          backgroundColor:
          color.withOpacity(0.15),

          child: Icon(
            icon,
            color: color,
            size: 18,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Text(
                title,

                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                subtitle,

                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _line() {

    return Container(
      margin: const EdgeInsets.only(
        left: 17,
        top: 6,
        bottom: 6,
      ),

      height: 28,
      width: 2,

      color: Colors.grey.shade300,
    );
  }

  Widget _infoRow(
      String title,
      String value,
      ) {

    return Row(
      mainAxisAlignment:
      MainAxisAlignment.spaceBetween,

      children: [

        Text(
          title,

          style: TextStyle(
            color: Colors.grey.shade700,
            fontSize: 14,
          ),
        ),

        Text(
          value,

          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}