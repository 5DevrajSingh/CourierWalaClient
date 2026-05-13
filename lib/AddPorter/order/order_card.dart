
import 'package:courierwala/utility/AppStrings.dart';
import 'package:courierwala/utility/pref_service.dart';
import 'package:flutter/material.dart';
class OrderCard extends StatelessWidget {
  final String vehicle;
  final String fare;
  final String date;
  final String pickup;
  final String drop;
  final String status;

  const OrderCard({
    super.key,
    required this.vehicle,
    required this.fare,
    required this.date,
    required this.pickup,
    required this.drop,
    required this.status,
  });

  /// 🔹 STATUS STEP LOGIC
  /// STEP STATUS

  int getStep() {

    switch (status) {

      case "searching":
      case "driver_assigned":
        return 1;

      case "driver_reached_pickup":
      case "parcel_picked":
        return 2;

      case "going_to_drop":
        return 3;

      case "driver_reached_drop":
      case "parcel_delivered":
        return 4;

      case "payment_success":
      case "completed":
        return 5;

      default:
        return 0;
    }
  }

  /// STEP COLOR

  Color getColor(int index) {

    if (status == "cancelled") {
      return Colors.red;
    }

    return index <= getStep()
        ? Colors.green
        : Colors.grey.shade300;
  }

  /// TOP STATUS COLOR

  Color getStatusColor() {

    switch (status) {

      case "searching":
      case "driver_assigned":
      case "driver_reached_pickup":
      case "parcel_picked":
      case "going_to_drop":
      case "driver_reached_drop":
        return Colors.blue;

      case "parcel_delivered":
      case "payment_success":
      case "completed":
        return Colors.green;

      case "cancelled":
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  /// STATUS TEXT

  String getStatusText() {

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
        return "Payment Completed";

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
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// ------------------------------------------------
          /// TOP HEADER
          /// ------------------------------------------------

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    PrefService.getString(AppStrings.userName).toString(),

                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    date,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              /// STATUS CHIP

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: getStatusColor().withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30),
                ),

                child: Text(
                  getStatusText(),

                  style: TextStyle(
                    color: getStatusColor(),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          /// ------------------------------------------------
          /// PICKUP
          /// ------------------------------------------------

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Icon(
                Icons.radio_button_checked,
                color: Colors.green,
                size: 18,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  pickup,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// ------------------------------------------------
          /// TRACKING
          /// ------------------------------------------------

          Row(
            children: [

              /// PICKUP

              Expanded(
                child: Column(
                  children: [

                    CircleAvatar(
                      radius: 14,
                      backgroundColor: getColor(1),
                      child: const Icon(
                        Icons.inventory_2,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "Pickup",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: getColor(1),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  margin: EdgeInsets.only(bottom: 15),
                  height: 3,
                  color: getColor(2),
                ),
              ),

              /// ON THE WAY

              Expanded(
                child: Column(
                  children: [

                    CircleAvatar(
                      radius: 17,
                      backgroundColor: getColor(2),

                      child: const Icon(
                        Icons.local_shipping,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "On The Way",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: getColor(2),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  margin: EdgeInsets.only(bottom: 15),
                  height: 3,
                  color: getColor(3),
                ),
              ),

              /// DELIVERED

              Expanded(
                child: Column(
                  children: [

                    CircleAvatar(
                      radius: 14,
                      backgroundColor: getColor(3),

                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "Delivered",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: getColor(3),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// ------------------------------------------------
          /// DROP
          /// ------------------------------------------------

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Icon(
                Icons.location_on,
                color: Colors.red,
                size: 18,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  drop,

                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Divider(
            color: Colors.grey.shade200,
          ),

          const SizedBox(height: 8),

          /// ------------------------------------------------
          /// VEHICLE + FARE
          /// ------------------------------------------------

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Row(
                children: [

                  if (vehicle == "BIKE")
                    Image.asset(
                      "assets/porter/bike.png",
                      width: 34,
                    ),

                  if (vehicle == "MINI")
                    Image.asset(
                      "assets/porter/truck.png",
                      width: 34,
                    ),

                  if (vehicle == "TRUCK")
                    Image.asset(
                      "assets/porter/truck1.png",
                      width: 34,
                    ),

                  const SizedBox(width: 8),

                  Text(
                    vehicle,

                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              Text(
                "₹$fare",

                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
    // return Container(
    //   margin: const EdgeInsets.only(bottom: 15),
    //   padding: const EdgeInsets.all(14),
    //   decoration: BoxDecoration(
    //     color: Colors.white,
    //     borderRadius: BorderRadius.circular(14),
    //     boxShadow: [
    //       BoxShadow(color: Colors.grey.shade200, blurRadius: 6)
    //     ],
    //   ),
    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //
    //       /// 🔝 TOP (Vehicle + Price + Status)
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         children: [
    //           Text("${PrefService.getString(AppStrings.userName)}",
    //               style: const TextStyle(
    //                   fontSize: 16, fontWeight: FontWeight.bold)),
    //
    //           Text(
    //             getStatusText(),
    //             style: TextStyle(
    //               color: getStatusColor(),
    //               fontSize: 12,
    //               fontWeight: FontWeight.w600,
    //             ),
    //           ),
    //         ],
    //       ),
    //
    //       const SizedBox(height: 6),
    //
    //       Text(date, style: const TextStyle(color: Colors.grey)),
    //
    //       const SizedBox(height: 10),
    //
    //       /// 📍 PICKUP
    //       Text("📍 $pickup"),
    //
    //       const SizedBox(height: 15),
    //
    //       /// 🚦 TRACKING LINE
    //       Row(
    //         children: [
    //           _dot(getColor(1)),
    //           _line(getColor(2)),
    //           _dot(getColor(2)),
    //           _line(getColor(3)),
    //           _dot(getColor(3)),
    //         ],
    //       ),
    //
    //       const SizedBox(height: 6),
    //
    //       /// LABELS
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         children: const [
    //           Text("Pickup", style: TextStyle(fontSize: 10)),
    //           Text("Process", style: TextStyle(fontSize: 10)),
    //           Text("Delivered", style: TextStyle(fontSize: 10)),
    //         ],
    //       ),
    //
    //       const SizedBox(height: 15),
    //
    //       /// 📍 DROP + DETAILS
    //       Text("🏁 $drop"),
    //
    //       const SizedBox(height: 10),
    //
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         children: [
    //           Row(
    //             children: [
    //               if (vehicle == "BIKE")
    //                 Image.asset("assets/porter/bike.png", width: 30),
    //
    //               if (vehicle == "MINI")
    //                 Image.asset("assets/porter/truck.png", width: 30),
    //
    //               if (vehicle == "TRUCK")
    //                 Image.asset("assets/porter/truck1.png", width: 30),
    //               SizedBox(width: 3,),
    //               Text("$vehicle"),
    //               SizedBox(width: 3,),
    //
    //
    //             ],
    //           ),
    //
    //           Text("💰 ₹$fare"),
    //         ],
    //       ),
    //     ],
    //   ),
    // );
  }

  /// 🔵 DOT
  Widget _dot(Color color) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  /// ➖ LINE
  Widget _line(Color color) {
    return Expanded(
      child: Container(
        height: 3,
        color: color,
      ),
    );
  }
}





//
// class OrderCard extends StatelessWidget {
//   final String vehicle;
//   final String fare;
//   final String date;
//   final String pickup;
//   final String drop;
//   final String status;
//
//   const OrderCard({
//     super.key,
//     required this.vehicle,
//     required this.fare,
//     required this.date,
//     required this.pickup,
//     required this.drop,
//     required this.status,
//   });
//
//   Color getStatusColor() {
//     switch (status) {
//       case "completed":
//         return Colors.green;
//       case "failed":
//         return Colors.orange;
//       case "progress":
//         return Colors.blue;
//       default:
//         return Colors.grey;
//     }
//   }
//
//   String getStatusText() {
//     switch (status) {
//       case "completed":
//         return AppStrings.complete;
//       case "failed":
//         return "Failed";
//       case "progress":
//         return "In Progress";
//       default:
//         return "Pending";
//     }
//   }
//
//   IconData getStatusIcon() {
//     switch (status) {
//       case "completed":
//         return Icons.check_circle;
//       case "failed":
//         return Icons.cancel;
//       case "progress":
//         return Icons.local_shipping;
//       default:
//         return Icons.access_time;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 15),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade200,
//             blurRadius: 6,
//           )
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//
//           /// 🔹 Top Row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 vehicle,
//                 style: const TextStyle(
//                     fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               Text("₹$fare",
//                   style: const TextStyle(fontWeight: FontWeight.bold)),
//             ],
//           ),
//
//           const SizedBox(height: 8),
//
//           Text(
//             date,
//             style: const TextStyle(color: Colors.grey),
//           ),
//
//           const SizedBox(height: 10),
//
//           /// 📍 Pickup & Drop
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.grey.shade100,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("📍 $pickup"),
//                 const SizedBox(height: 5),
//                 Text("📍 $drop"),
//               ],
//             ),
//           ),
//
//           const SizedBox(height: 10),
//
//           /// ✅ Bottom Row
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   Icon(getStatusIcon(),
//                       color: getStatusColor(), size: 18),
//                   const SizedBox(width: 5),
//                   Text(
//                     getStatusText(),
//                     style: TextStyle(color: getStatusColor()),
//                   ),
//                 ],
//               ),
//               ElevatedButton(
//                 onPressed: () {},
//                 child: const Text(AppStrings.bookAgain),
//               )
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }