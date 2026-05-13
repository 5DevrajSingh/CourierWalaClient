import 'package:flutter/material.dart';

class DropLocationSubmit extends StatefulWidget {
  const DropLocationSubmit({super.key});

  @override
  State<DropLocationSubmit> createState() => _DropLocationSubmitState();
}

class _DropLocationSubmitState extends State<DropLocationSubmit> {
  bool useMyNumber = true;
  int selectedType = 0; // 0=Home,1=Shop,2=Other

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// 🔹 MAP BACKGROUND (dummy)
          Container(
            color: Colors.grey.shade300,
            child: const Center(child: Text("Google Map Here")),
          ),

          /// 🔹 BACK BUTTON
          Positioned(
            top: 50,
            left: 15,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),

          /// 🔹 CENTER PIN + LABEL
          const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_on, size: 40, color: Colors.green),
                SizedBox(height: 5),
                Text(
                  "Your goods will be picked from here",
                  style: TextStyle(
                    color: Colors.white,
                    backgroundColor: Colors.black87,
                  ),
                )
              ],
            ),
          ),

          /// 🔥 BOTTOM FORM
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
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

                  /// DRAG HANDLE
                  Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// LOCATION ROW
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.green),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Noida",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600)),
                            Text("Noida, Uttar Pradesh, India",
                                style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        child: const Text("Change"),
                      )
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// ADDRESS FIELD
                  _textField("House / Apartment / Shop (optional)"),

                  const SizedBox(height: 10),

                  /// NAME FIELD
                  _textField("Sender's Name", value: "Devraj Singh"),

                  const SizedBox(height: 10),

                  /// MOBILE FIELD
                  _textField("Sender's Mobile number",
                      value: "9027208460"),

                  const SizedBox(height: 10),

                  /// CHECKBOX
                  Row(
                    children: [
                      Checkbox(
                        value: useMyNumber,
                        onChanged: (val) {
                          setState(() => useMyNumber = val!);
                        },
                      ),
                      const Text("Use my mobile number : 9027208460"),
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// SAVE AS
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Save as (optional):"),
                  ),

                  const SizedBox(height: 10),

                  /// BUTTONS
                  Row(
                    children: [
                      _chip("Home", 0),
                      const SizedBox(width: 10),
                      _chip("Shop", 1),
                      const SizedBox(width: 10),
                      _chip("Other", 2),
                    ],
                  ),

                  const SizedBox(height: 15),

                  /// CONFIRM BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Confirm And Proceed",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 TEXTFIELD
  Widget _textField(String hint, {String? value}) {
    return TextField(
      controller: value != null ? TextEditingController(text: value) : null,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  /// 🔹 CHIP BUTTON
  Widget _chip(String text, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => selectedType = index);
        },
        child: Container(
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selectedType == index
                ? Colors.blue.withOpacity(0.1)
                : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selectedType == index
                  ? Colors.blue
                  : Colors.grey.shade300,
            ),
          ),
          child: Text(text),
        ),
      ),
    );
  }
}