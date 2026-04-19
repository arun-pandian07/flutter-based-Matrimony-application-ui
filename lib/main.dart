import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:matrimonyapp_design/screens/splash_screen.dart';
import 'package:matrimonyapp_design/services/notification_service.dart';

import 'firebase_options.dart';

import 'package:matrimonyapp_design/screens/signup_screen.dart';
import 'package:matrimonyapp_design/screens/loginScreen.dart';
import 'package:matrimonyapp_design/screens/home_screen.dart';
import 'package:matrimonyapp_design/screens/update_profile_screen.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Background message received: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Poppins'),
      initialRoute: '/',
      routes: {
        '/login': (context) => const LogIn(),
        '/signup': (context) => const SignUp(),
        '/home': (context) => const HomeScreen(),
        '/update': (context) => const UpdateProfileScreen(),
        '/': (context) => const SplashScreen(),
      },
    );
  }
}
