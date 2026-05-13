
import 'package:courierwala/maps/provider/LocationProvider.dart';
import 'package:courierwala/maps/provider/MapProvider.dart';
import 'package:courierwala/maps/provider/TripProvider.dart';
import 'package:courierwala/splash_screen.dart';
import 'package:courierwala/utility/map_screen.dart';
import 'package:courierwala/utility/pref_service.dart';
import 'package:flutter/material.dart';
import 'AddPorter/address/pick_address.dart';
import 'AddPorter/address/saved_address.dart';
import 'AddPorter/dashboard.dart';
import 'AddPorter/help_support.dart';
import 'AddPorter/profile_details.dart';
import 'AddPorter/term_condition.dart';
import 'login_screen.dart';
import 'package:provider/provider.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await PrefService.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => MapProvider()),
        ChangeNotifierProvider(create: (_) => TripProvider()),
        // aur bhi providers add kar sakte ho
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const Dashboard(),
        '/savedAddress': (context) => const SavedAddress(),
        '/helpSupport': (context) => const HelpSupport(),
        '/termCondition': (context) => const TermCondition(),
        '/profileDetails': (context) => const ProfileDetails(),
        '/pickAddress': (context) => const PickAddress(),
        '/mapScreen': (context) => const MapScreen(),

      },
    );
  }
}

