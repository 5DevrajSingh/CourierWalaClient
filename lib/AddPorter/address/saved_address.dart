import 'package:courierwala/AddPorter/address/empty_address_widget.dart';
import 'package:courierwala/AddPorter/address/saved_address_widget.dart';

import 'package:flutter/material.dart';


import '../../database/AddressDao.dart';
import '../../model/AddressModel.dart';

class SavedAddress extends StatefulWidget {
  const SavedAddress({super.key});

  @override
  State<SavedAddress> createState() => _SavedAddressState();
}

class _SavedAddressState extends State<SavedAddress> {
  List<AddressModel> addressList = [];
  List<Map<String, dynamic>> addressList1 = [];


  @override
  void initState() {
    super.initState();
    loadAddresses();
  }

  Future<void> loadAddresses() async {
    final dao = AddressDao();
    addressList = await dao.getAllAddresses(userId: 1);
    setState(() {});

    /*

    final data = await AppDatabase.instance.getAddresses(1);
    setState(() {
      addressList = data;
    });
*/
  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F9),

      /// 🔹 AppBar
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: false,
        titleSpacing: 0,
        title: const Text(
          "Saved Address",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        /// 🔹 RIGHT SIDE SMALL BUTTON
        actions: addressList.isNotEmpty
            ? [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: SizedBox(
              height: 32, // ✅ smaller height
              child: OutlinedButton.icon(
                onPressed: () async {
                  await Navigator.pushReplacementNamed(context, '/pickAddress');

                  await loadAddresses(); // ✅ wapas aake refresh
                },
                icon: const Icon(Icons.add, size: 16),
                label: const Text(
                  "Add",
                  style: TextStyle(fontSize: 13),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  side: const BorderSide(color: Colors.blue),
                  foregroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          )
        ]
            : [],
      ),

      body: addressList.isEmpty
          ? const EmptyAddressWidget()
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: addressList.length,
        itemBuilder: (context, index) {
          return SavedAddressWidget(
            item: addressList[index],

            onDelete: () async {
              final dao = AddressDao();
              await dao.deleteAddress(addressList[index].id!);
              await loadAddresses();
            },

            onEdit: () async {
              await Navigator.pushNamed(
                context,
                '/pickAddress',
                arguments: addressList[index],
              );
              await loadAddresses();
            },
          );
        },
      ),
    );
  }
}
