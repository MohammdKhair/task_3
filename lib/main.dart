import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:task_3/home.dart';
import 'package:task_3/services/local_notification_services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LocalNotificationServices.initialize();
  Platform.isAndroid
      ? await Firebase.initializeApp(
          options: const FirebaseOptions(
            apiKey: "AIzaSyBeTohrPl9bhxWgNos23kwCbLAERqVOvVw",
            appId: "1:932190346503:android:b657614f5f4f5ce47339a2",
            messagingSenderId: "932190346503",
            projectId: "task-3-a2a3b",
            storageBucket: "task-3-a2a3b.firebasestorage.app",
          ),
        )
      : await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      debugShowCheckedModeBanner: false,
      home: const Home(title: 'Flutter Demo Home Page'),
    );
  }
}
