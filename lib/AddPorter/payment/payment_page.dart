import 'package:courierwala/utility/AppStrings.dart';
import 'package:flutter/material.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:html/dom.dart' as html_dom;

import '../../HtmlTextView.dart';


class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  TextEditingController amountController = TextEditingController();
  String htmlString =  "<!DOCTYPE html>  <html>  <head>  <meta charset='utf-8'>  <meta name='viewport' content='width=device-width, initial-scale=1'>  <link rel='stylesheet' href='styles/auctionSheet.css'>  </head>  <body>  <table class='json-table'><tr class='json-row'><td class='json-key'>Basic Information</td><td class='json-value'><table class='json-table'><tr class='json-row'><td class='json-key'>Lot No</td><td class='json-value'>2051</td></tr><tr class='json-row'><td class='json-key'>Year</td><td class='json-value'>R5</td></tr><tr class='json-row'><td class='json-key'>Vehicle Name</td><td class='json-value'>Step Wagon</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>Spada</td></tr><tr class='json-row'><td class='json-key'>Doors</td><td class='json-value'>5W</td></tr><tr class='json-row'><td class='json-key'>Point</td><td class='json-value'>4</td></tr></table></td></tr><tr class='json-row'><td class='json-key'>Specifications</td><td class='json-value'><table class='json-table'><tr class='json-row'><td class='json-key'>Use</td><td class='json-value'>Private</td></tr><tr class='json-row'><td class='json-key'>CC</td><td class='json-value'>1500 cc</td></tr><tr class='json-row'><td class='json-key'>Fuel</td><td class='json-value'>Gasoline</td></tr><tr class='json-row'><td class='json-key'>Transmission</td><td class='json-value'>IAT WAA</td></tr><tr class='json-row'><td class='json-key'>Color</td><td class='json-value'>Black</td></tr><tr class='json-row'><td class='json-key'>Color No</td><td class='json-value'>NH731P</td></tr><tr class='json-row'><td class='json-key'>Trim Color</td><td class='json-value'>Black</td></tr><tr class='json-row'><td class='json-key'>Seating Capacity</td><td class='json-value'>7 people</td></tr></table></td></tr><tr class='json-row'><td class='json-key'>Registration Details</td><td class='json-value'><table class='json-table'><tr class='json-row'><td class='json-key'>Model Code</td><td class='json-value'>5BA-RP6</td></tr><tr class='json-row'><td class='json-key'>Chassis Number</td><td class='json-value'>RP6-1113318</td></tr><tr class='json-row'><td class='json-key'>Registration No</td><td class='json-value'>Shiga 301 Te 1775</td></tr><tr class='json-row'><td class='json-key'>Document Expiration</td><td class='json-value'>-</td></tr><tr class='json-row'><td class='json-key'>Import Car</td><td class='json-value'>-</td></tr><tr class='json-row'><td class='json-key'>Paid Recycle Fee</td><td class='json-value'>12,310 JPY</td></tr></table></td></tr><tr class='json-row'><td class='json-key'>Mileage</td><td class='json-value'>38,792 km</td></tr><tr class='json-row'><td class='json-key'>Auction Grade</td><td class='json-value'>4</td></tr><tr class='json-row'><td class='json-key'>Interior Grade</td><td class='json-value'>B</td></tr><tr class='json-row'><td class='json-key'>Exterior Grade</td><td class='json-value'>C</td></tr><tr class='json-row'><td class='json-key'>Equipment</td><td class='json-value'><ul class='json-list'><li class='json-list-item'>Auction Debut</li><li class='json-list-item'>Honda Sensing</li><li class='json-list-item'>Dual Power Sliders</li><li class='json-list-item'>Blind Spot Information</li><li class='json-list-item'>Power Back Door</li><li class='json-list-item'>Rear Seat Monitor</li><li class='json-list-item'>Seat Heater</li><li class='json-list-item'>Paddle Shift</li><li class='json-list-item'>Half Leather Seats</li><li class='json-list-item'>ETC</li><li class='json-list-item'>Navi TV</li><li class='json-list-item'>ABS</li><li class='json-list-item'>Airbag</li><li class='json-list-item'>Alloy Wheels</li><li class='json-list-item'>Power Steering</li><li class='json-list-item'>Power Windows</li></ul></td></tr><tr class='json-row'><td class='json-key'>Inspector Notes</td><td class='json-value'>Interior trim scratches. Small scratches on exterior. Bumper bottom A.</td></tr><tr class='json-row'><td class='json-key'>Damages</td><td class='json-value'><div class='json-array'><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Front Bumper</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Hood</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Left Front Fender</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Left Front Door</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Left Rear Door</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Left Rear Fender</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Right Front Fender</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Right Front Door</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Right Rear Door</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Right Rear Fender</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Rear Bumper</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Roof</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Dent</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>G</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Roof</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Scratch</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>A1</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Front Left Corner</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Condition</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>[4]</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Front Right Corner</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Condition</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>[4]</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Rear Left Corner</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Condition</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>[4]</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Rear Right Corner</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Condition</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>[4]</td></tr></table></div><div class='json-array-item'><table class='json-table'><tr class='json-row'><td class='json-key'>Part</td><td class='json-value'>Underbody</td></tr><tr class='json-row'><td class='json-key'>Type</td><td class='json-value'>Note</td></tr><tr class='json-row'><td class='json-key'>Grade</td><td class='json-value'>[Less]</td></tr></table></div></div></td></tr><tr class='json-row'><td class='json-key'>Additional Information</td><td class='json-value'><table class='json-table'><tr class='json-row'><td class='json-key'>Inspection Expiry</td><td class='json-value'>August 2027</td></tr><tr class='json-row'><td class='json-key'>Items to be sent later</td><td class='json-value'><ul class='json-list'><li class='json-list-item'>Warranty</li><li class='json-list-item'>Car manual</li><li class='json-list-item'>Spare key</li><li class='json-list-item'>Navi guidance</li><li class='json-list-item'>Other remotes</li></ul></td></tr><tr class='json-row'><td class='json-key'>Caution</td><td class='json-value'>Navi part number LXM-237VFLi</td></tr><tr class='json-row'><td class='json-key'>Measurements (cm)</td><td class='json-value'><table class='json-table'><tr class='json-row'><td class='json-key'>Length</td><td class='json-value'>483</td></tr><tr class='json-row'><td class='json-key'>Width</td><td class='json-value'>175</td></tr><tr class='json-row'><td class='json-key'>Height</td><td class='json-value'>184</td></tr></table></td></tr></table></td></tr></table>  </body>  </html>";

  String htmlToFormattedText(String htmlString) {
    final document = html_parser.parse(htmlString);

    StringBuffer buffer = StringBuffer();

    List<html_dom.Element> rows =
    document.getElementsByTagName("tr");

    for (var row in rows) {
      List<html_dom.Element> cols =
      row.getElementsByTagName("td");

      if (cols.length >= 2) {
        String key = cols[0].text.trim();
        String value = cols[1].text.trim();

        buffer.writeln("• $key");
        buffer.writeln("  $value");
        buffer.writeln();
      }
    }

    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFf1f4f9),
      appBar: AppBar(
        title: Text(
          // AppStrings.payment,
          "HTML To normal String data",
          style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),),
        backgroundColor: Colors.white,

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: HtmlTextView(
            htmlString: htmlString,
          )
        ),
      ),
      // body: DynamicHtmlView(
      //   htmlData: htmlString,
      // ),

    );
  }
// body: Column(
  //   children: [
  //     Container(
  //       margin: EdgeInsets.all(10),
  //       height: 150,
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         borderRadius: BorderRadius.circular(10),
  //       ),
  //       child: Padding(
  //         padding: const EdgeInsets.all(10.0),
  //         child: Column(
  //           children: [
  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //               children: [
  //                 Text(AppStrings.creditBalance, style: TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w500),),
  //                 Icon(Icons.arrow_forward_ios_rounded,size: 20, color: Colors.black87,)
  //               ],
  //             ),
  //             const SizedBox(height: 5,),
  //             Row(
  //
  //               children: [
  //                 Icon(Icons.wallet_outlined,size: 35, color: Colors.blueAccent,),
  //                 const SizedBox(width: 2,),
  //                 Text("₹0", style: TextStyle(fontSize: 25, color: Colors.black87, fontWeight: FontWeight.bold),)
  //               ],
  //             ),
  //             const SizedBox(height: 10,),
  //             InkWell(
  //               onTap: (){
  //                 paymentBottomSheet(context);
  //               },
  //               child: Container(
  //                 height: 45,
  //                 decoration: BoxDecoration(
  //                     color: Colors.blueAccent,
  //                     borderRadius: BorderRadius.circular(10)
  //                 ),
  //                 child: Center(
  //                   child: Text(AppStrings.addMoney, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),),
  //                 ),
  //               ),
  //             )
  //
  //
  //           ],
  //         ),
  //       ),
  //     )
  //   ],
  // )
  void paymentBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom, // 👈 KEY LINE
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(25),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// 🔹 DRAG HANDLE
                  Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// 🔹 TITLE
                  Row(
                    children: [
                      Text(
                        AppStrings.addMoney,
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  Center(
                    child: SizedBox(
                      width: 150,
                      child: TextField(
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: "\u20B90", // ₹0
                          hintStyle: TextStyle(
                            fontSize: 28,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onChanged: (value) {
                          // optional validation
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      amountBox("500"),
                      amountBox("1000"),
                      amountBox("2000"),
                    ],
                  ),
                  const SizedBox(height: 20,),
                  InkWell(
                    onTap: (){
                      String amount = amountController.text;

                      if (amount.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text(AppStrings.enterAmount)),
                        );
                        return;
                      }

                    },
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                          color: Colors.blueAccent,
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Center(
                        child: Text(AppStrings.addMoney, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20,),


                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget amountBox(String amount) {
    return InkWell(
      onTap: () {
        amountController.text = amount;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        width: 80,
        height: 30,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black87, width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            "\u20B9$amount",
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
