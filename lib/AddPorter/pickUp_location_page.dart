import 'package:flutter/material.dart';


class PickupLocationPage extends StatefulWidget {
  const PickupLocationPage({super.key});

  @override
  State<PickupLocationPage> createState() => _PickupLocationPageState();
}

class _PickupLocationPageState extends State<PickupLocationPage> {
  TextEditingController searchController = TextEditingController();

  bool isSearching = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf1f4f9),

      body: SafeArea(
        child: Stack(
          children: [

            /// 🔹 BACK BUTTON
            Positioned(
              top: 10,
              left: 10,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back),
                ),
              )
            ),

            /// 🔹 SEARCH BAR + RESULT
            Positioned(
              top: 50,
              left: 10,
              right: 10,
              bottom: 0,
              child: Column(
                children: [

                  /// 🔹 SEARCH BOX
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 15,
                          spreadRadius: 1,
                          color: Colors.black12,
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_pin, color: Colors.blueAccent),
                        const SizedBox(width: 10),

                        /// 🔹 TEXTFIELD
                        Expanded(
                          child: Container(
                            height: 45,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.blue, width: 1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: TextField(
                              controller: searchController,
                              onChanged: (value) {
                                setState(() {
                                  isSearching = value.isNotEmpty;
                                });
                              },
                              style: const TextStyle(fontSize: 13),
                              textAlignVertical: TextAlignVertical.center, // ✅ IMPORTANT
                              decoration: InputDecoration(
                                hintText: "Search Area & Street name...",
                                border: InputBorder.none,

                                /// ✅ PERFECT ALIGNMENT
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 12, // 👈 adjust this if needed
                                ),

                                /// 🔥 CLEAR ICON FIXED
                                suffixIcon: searchController.text.isNotEmpty
                                    ? IconButton(
                                  icon: const Icon(Icons.close, size: 18),
                                  onPressed: () {
                                    searchController.clear();
                                    setState(() => isSearching = false);
                                    FocusScope.of(context).unfocus();
                                  },
                                )
                                    : null,

                                suffixIconConstraints: const BoxConstraints(
                                  minHeight: 30,
                                  minWidth: 30,
                                ),
                              ),
                            ),
                          ),
                        ),

                        // const SizedBox(width: 8),
                        // const Icon(Icons.mic, color: Colors.blueAccent),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// 🔥 CONDITION UI
                  Expanded(
                    child: isSearching
                        ? _buildList()   // 👉 SHOW LIST
                        : InkWell(
                      onTap: (){
                        Navigator.pushNamed(context, '/mapScreen');
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        color: Colors.grey.shade100,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.location_on_outlined, color: Colors.blue),
                            SizedBox(width: 8),
                            Text(
                              "Select on map",
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 DUMMY LIST
  Widget _buildList() {
    List<String> locations = [
      "Noida",
      "Noida International Airport",
      "Noida City Centre Bus Stand",
      "Noida Stadium",
      "Noida City Center",
    ];
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemCount: locations.length,
        separatorBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(left: 15),
          child: Divider(
            height: 1,
            color: Colors.grey.shade300,
          ),
        ),
        itemBuilder: (context, index) {
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            title: Text(
              locations[index],
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            subtitle: const Text(
              "Uttar Pradesh, India",
              style: TextStyle(fontSize: 12),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: Colors.grey,
            ),
            onTap: () {
              searchController.text = locations[index];

              setState(() {
                isSearching = false; // optional (list hide karne ke liye)
              });
            },
          );
        },
      ),
    );

  }
}
