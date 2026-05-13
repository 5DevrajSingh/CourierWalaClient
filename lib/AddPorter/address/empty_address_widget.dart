import 'package:flutter/material.dart';


class EmptyAddressWidget extends StatefulWidget {
  const EmptyAddressWidget({super.key});

  @override
  State<EmptyAddressWidget> createState() => _EmptyAddressWidgetState();
}

class _EmptyAddressWidgetState extends State<EmptyAddressWidget> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          //  Empty Box
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Stack(
              children: [

                /// 🔹 Image
                Image.asset(
                  "assets/porter/maps.jpeg",
                  width: 180,
                  fit: BoxFit.fill,
                ),

                /// 🔹 Gray Transparent Overlay
                Positioned.fill(
                  child: Container(
                    color: Colors.grey.withOpacity(0.8), 
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          //  Text
          const Text(
            "Your address list is empty",
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              padding: const EdgeInsets.symmetric(
                  horizontal: 30, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/pickAddress');
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => PickAddress(),
              //   ),
              // );
            },
            child: const Text("Add Address", style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),),
          )
        ],
      ),
    );
  }
}
