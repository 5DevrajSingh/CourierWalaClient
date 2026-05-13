import 'package:courierwala/maps/provider/MapProvider.dart';
import 'package:courierwala/maps/provider/TripProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class DriverSearchingBottomSheet extends StatelessWidget {

  final String selectedVehicle;
  final String selectedFare;
  final String pickAddress;
  final String dropAddress;

  const DriverSearchingBottomSheet({
    super.key,
    required this.selectedVehicle,
    required this.selectedFare,
    required this.pickAddress,
    required this.dropAddress,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<TripProvider>(
      builder: (context, provider, child) {

        return SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),

            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(25),
              ),
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                /// drag handle
                Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  height: 90,
                  width: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green.shade50,
                  ),

                  child: provider.isDriverAssigned

                  /// DRIVER FOUND
                      ? Icon(
                    Icons.person,
                    size: 80,
                    color: Colors.green,
                  )

                  /// SEARCHING
                      : const Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(
                      strokeWidth: 5,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Text(
                  provider.isDriverAssigned
                      ? "Driver Found 🎉"
                      : "Searching Driver...",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  provider.isDriverAssigned
                      ? "${provider.driverName} accepted your ride"
                      : "Looking for nearby drivers",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey.shade700,
                  ),
                ),

                const SizedBox(height: 25),

                /// route card
                Container(
                  padding: const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Column(
                    children: [

                      Row(
                        children: [

                          const Icon(
                            Icons.location_on,
                            color: Colors.green,
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              "${pickAddress}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        ],
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [

                          const Icon(
                            Icons.flag,
                            color: Colors.red,
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              "${dropAddress}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// fare section
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child:  Row(
                        children: [

                          Icon(

                            selectedVehicle.toLowerCase() == "truck"
                                ? Icons.local_shipping

                                : selectedVehicle.toLowerCase() == "bike"
                                ? Icons.two_wheeler

                                : selectedVehicle.toLowerCase() == "mini"
                                ? Icons.fire_truck

                                : Icons.local_shipping,
                          ),

                          const SizedBox(width: 8),

                          Text(
                            selectedVehicle,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        ],
                      ),
                    ),

                     Text(
                      "₹$selectedFare",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 25),

                Text(
                  provider.isDriverAssigned
                      ? "Driver is on the way"
                      : "This may take a few seconds",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    // return Consumer<TripProvider>(
    //   builder: (context, provider, child) {
    //
    //     return Container(
    //       height: 300,
    //       width: double.infinity,
    //       padding: const EdgeInsets.all(20),
    //
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: [
    //
    //           const CircularProgressIndicator(),
    //
    //           const SizedBox(height: 20),
    //
    //           Text(
    //             provider.isDriverAssigned
    //                 ? "Driver Found"
    //                 : "Searching Driver...",
    //             style: const TextStyle(
    //               fontSize: 20,
    //               fontWeight: FontWeight.bold,
    //             ),
    //           ),
    //
    //           const SizedBox(height: 10),
    //
    //           Text(
    //             provider.isDriverAssigned
    //                 ? provider.driverName
    //                 : "Please wait while we find nearby drivers",
    //           ),
    //         ],
    //       ),
    //     );
    //   },
    // );
  }
}