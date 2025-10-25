// import 'package:flutter/material.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';

// class NotificationUtils {
//   static void showNotificationPopup(BuildContext context, String title, String body) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//             Text(body),
//           ],
//         ),
//         backgroundColor: Colors.blue,
//         duration: Duration(seconds: 5),
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }
// }