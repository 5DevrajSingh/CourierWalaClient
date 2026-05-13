import 'package:courierwala/utility/AppStrings.dart';
import 'package:flutter/material.dart';


class EmptyOrdersWidget extends StatelessWidget {
  const EmptyOrdersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          //  Empty Box
          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.shopping_bag_outlined,
              size: 60,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 20),

          //  Text
          const Text(
            AppStrings.orderListEmpty,
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),

          // const SizedBox(height: 20),
          // ElevatedButton(
          //   style: ElevatedButton.styleFrom(
          //     padding: const EdgeInsets.symmetric(
          //         horizontal: 30, vertical: 12),
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(10),
          //     ),
          //   ),
          //   onPressed: () {
          //     Navigator.pushReplacementNamed(context, "/home");
          //   },
          //   child: const Text("Continue Order"),
          // )
        ],
      ),
    );
  }
}