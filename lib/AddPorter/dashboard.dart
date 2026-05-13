
import 'package:courierwala/AddPorter/payment/payment_page.dart';
import 'package:courierwala/utility/AppStrings.dart';
import 'package:flutter/material.dart';

import 'account_page.dart';
import 'home_page.dart';
import 'order/order_page.dart';


class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {

  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    OrderPage(),
    // PaymentPage(),
    AccountPage(),
  ];

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTap,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,

        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: AppStrings.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_shopping_cart),
            label: AppStrings.order,
          ),

          // BottomNavigationBarItem(
          //   icon: Icon(Icons.payment),
          //   label: AppStrings.payment,
          // ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: AppStrings.account,
          ),
        ],
      ),
    );
  }
}
