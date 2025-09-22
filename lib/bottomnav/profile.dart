import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class profile extends StatefulWidget {
  const profile({super.key});

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  bool isswithed = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Center(
          child: Text(
            "Profile",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.edit_outlined, color: Colors.white),
          ),
        ],
      ),
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.only(top: 60, left: 16, right: 16, bottom: 0),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 44),
                      child: Text(
                        'Jessika',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.cyanAccent[200],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 70),
                      child: Text(
                        ' California, USA',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 190,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 490,
              width: 400,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(24),
                  topLeft: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        ListTile(
                          leading: Icon(Icons.mode_comment_outlined),
                          title: Text('Massages'),
                          trailing: Icon(Icons.arrow_forward_ios),
                        ),
                        ListTile(
                          leading: Icon(Icons.feed_outlined),
                          title: Text('Feed Post'),
                          trailing: Icon(Icons.arrow_forward_ios),
                        ),
                        ListTile(
                          leading: Icon(Icons.security),
                          title: Text('Security & Privacy'),
                          trailing: Icon(Icons.arrow_forward_ios),
                        ),
                        ListTile(
                          leading: Icon(LucideIcons.headphones),
                          title: Text('Support'),
                          trailing: Icon(Icons.arrow_forward_ios),
                        ),
                        ListTile(
                          leading: Icon(LucideIcons.settings),
                          title: Text('Settings'),
                          trailing: Icon(Icons.arrow_forward_ios),
                        ),
                        SwitchListTile(
                          value: isswithed,
                          onChanged: (value) {
                            setState(() {
                              isswithed = value;
                            });
                          },
                          secondary: Icon(Icons.notifications_none),
                          title: Text("Notifications"),
                          activeColor: Colors.blueAccent,
                          inactiveTrackColor: Colors.grey[300],
                        ),

                        ListTile(
                          leading: Icon(Icons.logout),
                          title: Text('Log Out'),
                          trailing: Icon(Icons.arrow_forward_ios),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            // padding: EdgeInsets.all(10),
            margin: EdgeInsets.symmetric(horizontal: 15, vertical: 56),
            height: 60,
            width: 60,
            child: CircleAvatar(
              backgroundColor: Colors.blue,
              backgroundImage: AssetImage('asset/image/female.png'),
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
//
// class ProfileScreen extends StatefulWidget {
//   final String userName;
//
//   ProfileScreen({super.key, required this.userName});
//
//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }
//
// class _ProfileScreenState extends State<ProfileScreen> {
//   @override
//   Widget build(BuildContext context) {
//     // Extract first two letters, capitalize them
//     String initials = widget.userName.isNotEmpty
//         ? widget.userName
//               .trim()
//               .split(' ')
//               .map((e) => e[0])
//               .take(2)
//               .join()
//               .toUpperCase()
//         : 'NA';
//
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(title: const Text('Profile')),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           CircleAvatar(
//             radius: 50,
//             backgroundColor: Colors.deepPurple, // You can customize the color
//             child: Text(
//               initials,
//               style: const TextStyle(
//                 fontSize: 30,
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           const SizedBox(height: 29),
//           // Text(widget.userName, style: const TextStyle(fontSize: 24)),
//           Container(
//             height: 68,
//             // padding: EdgeInsets.all(5),
//             margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border(bottom: BorderSide(width: 2)),
//             ),
//
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(20.0),
//
//                   child: Row(
//                     spacing: 10,
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Name: ",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                       Text('Tahir khan ', style: TextStyle(fontSize: 16)),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             height: 68,
//             // padding: EdgeInsets.all(5),
//             margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border(bottom: BorderSide(width: 2)),
//             ),
//
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(20.0),
//
//                   child: Row(
//                     spacing: 10,
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Email: ",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                       Text(
//                         'mtahirmusman2@gmail.com ',
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             height: 68,
//             // padding: EdgeInsets.all(5),
//             margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border(bottom: BorderSide(width: 2)),
//             ),
//
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(20.0),
//
//                   child: Row(
//                     spacing: 10,
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Text(
//                         "ID: ",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                       Text(
//                         '68874f410d768ab2d8726884',
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
