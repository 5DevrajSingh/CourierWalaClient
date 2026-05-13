import 'package:courierwala/AddPorter/order/empty_orders_widget.dart';
import 'package:courierwala/AddPorter/order/order_card.dart';
import 'package:courierwala/database/orders_payment_dao.dart';
import 'package:courierwala/utility/AppStrings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../maps/provider/TripProvider.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<TripProvider>().getAllOrders();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFf1f4f9),

      appBar: AppBar(

        title: const Text(
          AppStrings.order,
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: Colors.white,
      ),

      body: Consumer<TripProvider>(
        builder: (context, provider, child) {

          /// LOADING
          if (provider.isLoadingOrders) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          /// EMPTY
          if (
          provider.currentOrderList.isEmpty &&
              provider.previousOrderList.isEmpty
          ) {

            return const EmptyOrdersWidget();
          }

          return SingleChildScrollView(

            child: Column(

              children: [

                /// ---------------- CURRENT ORDERS ----------------

                if (provider.currentOrderList.isNotEmpty) ...[

                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Current Orders",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  ListView.builder(

                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

                    padding: const EdgeInsets.symmetric(horizontal: 12),

                    itemCount: provider.currentOrderList.length,

                    itemBuilder: (context, index) {

                      final order =
                      provider.currentOrderList[index];

                      return OrderCard(

                        vehicle: order.vehicleType,

                        fare: order.fare,

                        date: order.createdAt,

                        pickup: order.pickupAddress,

                        drop: order.dropAddress,

                        status: order.rideStatus,
                      );
                    },
                  ),
                ],

                /// ---------------- PREVIOUS ORDERS ----------------

                if (provider.previousOrderList.isNotEmpty) ...[

                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Previous Orders",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  ListView.builder(

                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

                    padding: const EdgeInsets.symmetric(horizontal: 12),

                    itemCount: provider.previousOrderList.length,

                    itemBuilder: (context, index) {

                      final order =
                      provider.previousOrderList[index];

                      return OrderCard(

                        vehicle: order.vehicleType,

                        fare: order.fare,

                        date: order.createdAt,

                        pickup: order.pickupAddress,

                        drop: order.dropAddress,

                        status: order.rideStatus,
                      );
                    },
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}










































// class OrderPage extends StatefulWidget {
//   const OrderPage({super.key});
//
//   @override
//   State<OrderPage> createState() => _OrderPageState();
// }
//
// class _OrderPageState extends State<OrderPage> {
//   List<Map<String, dynamic>> orders = [];
//
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       context.read<TripProvider>().getAllOrders();
//     });
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFf1f4f9),
//       appBar: AppBar(
//         title: const Text(
//           AppStrings.order,
//           style: TextStyle(
//               fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.white,
//       ),
//       body: orders.isEmpty
//           ? const EmptyOrdersWidget()
//           : ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: orders.length,
//               itemBuilder: (context, index) {
//                 final order = orders[index]; // 👈 YE ADD KARO
//
//                 return OrderCard(
//                   vehicle: order["vehicle"] ?? "",
//                   fare: order["orderAmount"].toString(),
//                   date: order["createdAt"] ?? "",
//                   pickup: order["pickupAddress"] ?? "",
//                   drop: order["dropAddress"] ?? "",
//                   status: order["orderStatus"] ?? "",
//                 );
//               },
//             ),
//     );
//   }
// }
