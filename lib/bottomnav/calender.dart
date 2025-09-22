// import 'package:flutter/material.dart';
//
// class NotificationScreen extends StatelessWidget {
//   final List<Map<String, dynamic>> notifications = [
//     {'#channel': 'general', 'unreadCount': 3},
//     {'#channel': 'general', 'unreadCount': 2},
//     {'#channel': 'general', 'unreadCount': 3},
//     {'#channel': 'general', 'unreadCount': 4},
//     {'#channel': 'Issues', 'unreadCount': 5},
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.deepPurple,
//         title: Text('Notification',style: TextStyle(color: Colors.white),),
//       ),
//       backgroundColor: Colors.grey[200],
//       body: Center(
//         child: Container(
//           width: 390,
//           margin: EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.white10,
//             // border: Border(top:),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Column(
//             children: [
//               // Header
//               // Container(
//               //   padding: EdgeInsets.all(12),
//               //   alignment: Alignment.centerLeft,
//               //   child: Text(
//               //     'Notifications',
//               //     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//               //   ),
//               // ),
//               // Divider(height: 1, color: Colors.black),
//
//               // ListView builder inside fixed-height container
//               Container(
//                 height: 300, // scrollable area height
//                 child: ListView.builder(
//                   itemCount: notifications.length,
//                   itemBuilder: (context, index) {
//                     final item = notifications[index];
//
//                     return Container(
//                       decoration: BoxDecoration(
//                         border: Border(
//                           bottom: BorderSide(color: Colors.black, width: 0.5),
//                         ),
//                       ),
//                       child: ListTile(
//                         dense: true,
//                         title: Text("#channel: ${item['#channel']}"),
//                         trailing: item['unreadCount'] > 0
//                             ? Container(
//                           padding: EdgeInsets.all(6),
//                           decoration: BoxDecoration(
//                             color: Colors.red,
//                             shape: BoxShape.circle,
//                           ),
//                           child: Text(
//                             '${item['unreadCount']}',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         )
//                             : null,
//                         onTap: () {
//                           // Handle tap
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text('Tapped on ${item['group']}'),
//                             ),
//                           );
//                         },
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class calender extends StatefulWidget {
  const calender({super.key});

  @override
  State<calender> createState() => _calenderState();
}

class _calenderState extends State<calender> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('calender'),
      ),
    );
  }
}
