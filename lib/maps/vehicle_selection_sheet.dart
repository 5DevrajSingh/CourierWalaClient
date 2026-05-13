import 'package:courierwala/maps/provider/MapProvider.dart';
import 'package:courierwala/maps/ride_confirm_screen.dart';
import 'package:courierwala/utility/AppColors.dart';
import 'package:flutter/material.dart';

class VehicleSelectionSheet extends StatefulWidget {
  final MapProvider provider;

  const VehicleSelectionSheet({super.key, required this.provider});

  @override
  State<VehicleSelectionSheet> createState() =>
      _VehicleSelectionSheetState();
}

class _VehicleSelectionSheetState extends State<VehicleSelectionSheet> {

  String selectedVehicle = "bike";


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 400,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔹 Title
          const Text(
            "Select Vehicle",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          ///  Vehicle list

          _vehicleTile(
            "Bike",
            "₹${widget.provider.bikeFare.toStringAsFixed(0)}",
            "bike",
            Image.asset(
              'assets/porter/bike.png',
              height: 100,
              width: 100,
            ),
          ),

          _vehicleTile(
            "Mini",
            "₹${widget.provider.miniFare.toStringAsFixed(0)}",
            "mini",
            Image.asset(
              'assets/porter/truck.png',
              height: 100,
              width: 100,
            ),
          ),

          _vehicleTile(
            "Truck",
            "₹${widget.provider.truckFare.toStringAsFixed(0)}",
            "truck",
            Image.asset(
              'assets/porter/truck1.png',
              height: 100,
              width: 100,
            ),
          ),

          const Spacer(),

          /// ✅ Confirm Ride
          ElevatedButton(

            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              backgroundColor: AppColors.buttonEnabled,
            ),
            onPressed: () {

              Navigator.pop(context);

              ///  Go next screen
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => RideConfirmScreen(
                    vehicle: selectedVehicle,

                    provider: widget.provider,
                  ),
                ),
              );
            },
            child: const Text("Continue", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),),
          )
        ],
      ),
    );
  }


  Widget _vehicleTile(String title, String price, String type, Image image) {
    bool isSelected = selectedVehicle == type;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? Colors.green.shade50 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? Colors.green : Colors.grey.shade300,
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
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(price),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: Colors.green)
            : const Icon(Icons.radio_button_off),
        onTap: () {

          setState(() {
            selectedVehicle = type;
          });
        },
      ),
    );
  }
}
