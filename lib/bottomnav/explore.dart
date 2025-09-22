import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class explore extends StatefulWidget {
  const explore({super.key});

  @override
  State<explore> createState() => _exploreState();
}

class _exploreState extends State<explore> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(
        title:Text("explore"),
      ),
    );
  }
}

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:wisdom/bottomnav/profile.dart';
//
// class profile extends StatefulWidget {
//   const profile({super.key});
//
//   @override
//   State<profile> createState() => _profileState();
// }
//
// class _profileState extends State<profile> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Profile')),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: Card(
//               // color: Colors.blue,
//               child: ListTile(
//                 title: Text('Profile'),
//                 trailing: IconButton(
//                   onPressed: () {
//                     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> ProfileScreen(userName:"")));
//                   },
//                   icon: Padding(
//                     padding: const EdgeInsets.only(left: 16),
//                     child: Icon(Icons.person),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: Card(
//               // color: Colors.blue,
//               child: ListTile(
//                 title: Text('Settings'),
//                 trailing: IconButton(
//                   onPressed: () {},
//                   icon: Padding(
//                     padding: const EdgeInsets.only(left: 16),
//                     child: Icon(Icons.settings),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: Card(
//               // color: Colors.blue,
//               child: ListTile(
//                 title: Text('Logout'),
//                 trailing: IconButton(
//                   onPressed: () {
//                     showDialog(
//                       context: context,
//                       builder: (context) => AlertDialog(
//                         title: Text("Logout"),
//                         content: Text("Are you sure you want to logout?"),
//                         actions: [
//                           TextButton(
//                             onPressed: () => Navigator.of(context).pop(),
//                             child: Text("Cancel"),
//                           ),
//                           TextButton(
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                               // Add actual logout logic here
//                             },
//                             child: Text("Logout"),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                   icon: Padding(
//                     padding: const EdgeInsets.only(left: 16),
//                     child: Icon(Icons.logout),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
