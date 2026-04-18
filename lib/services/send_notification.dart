import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart' as auth;

Future<String> getAccessToken() async {
  final jsonString = await rootBundle.loadString(
    'assets/notification_key/task-3-a2a3b-firebase-adminsdk-fbsvc-0248ebc5d8.json',
  );

  final accountCredentials = auth.ServiceAccountCredentials.fromJson(
    jsonString,
  );

  final scopes = ['https://www.googleapis.com/auth/firebase.messaging'];
  final client = await auth.clientViaServiceAccount(accountCredentials, scopes);

  return client.credentials.accessToken.data;
}

Future<String?> getToken() async {
  String? mytoken = await FirebaseMessaging.instance.getToken();
  print("================={$mytoken}==================");
  return mytoken;
}

Future<void> sendNotification({
  required String title,
  required String body,
  // required Map<String, String> data,
}) async {
  final String accessToken = await getAccessToken();
  final String fcmUrl =
      'https://fcm.googleapis.com/v1/projects/task-3-a2a3b/messages:send';
  final String? token = await getToken();
  final response = await http.post(
    Uri.parse(fcmUrl),
    headers: <String, String>{
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $accessToken',
    },
    body: jsonEncode(<String, dynamic>{
      'message': {
        'token': token,
        'notification': {'title': title, 'body': body},
      },
    }),
  );

  if (response.statusCode == 200) {
    print('===========Notification sent successfully=============');
  } else {
    print('Failed to send notification: ${response.body}');
  }
}
