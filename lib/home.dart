import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:task_3/services/local_notification_services.dart';
import 'package:task_3/services/send_notification.dart';

class Home extends StatefulWidget {
  const Home({super.key, required String title});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Timer? timer;

  @override
  void initState() {
    super.initState();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.notification != null) {
        LocalNotificationServices.showNotification(
          title: message.notification!.title,
          body: message.notification!.body,
        );
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                timer = Timer.periodic(Duration(seconds: 10), (timer) {
                  sendNotification(
                    title: "الله أكبر",
                    body: "اللهم صلي على سيدنا محمد ❤️",
                  );
                });
              },
              child: Text("Send Notification"),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                timer?.cancel();
              },
              child: Text("Stop Send Notification"),
            ),
          ],
        ),
      ),
    );
  }
}
