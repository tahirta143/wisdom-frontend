import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wisdom/bottomnav/calender.dart';
import 'package:wisdom/bottomnav/explore.dart';
import 'package:wisdom/bottomnav/feeds.dart';
import 'package:wisdom/bottomnav/home.dart';
import 'package:wisdom/bottomnav/profile.dart';

class bottomnavigation extends StatefulWidget {
  const bottomnavigation({super.key});

  @override
  State<bottomnavigation> createState() => _bottomnavigationState();
}

class _bottomnavigationState extends State<bottomnavigation> {
  int myindex=0;
  final List<Widget> _pages = [
    home(),
    feeds(),
    calender(),
    explore(),
    profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: _pages[myindex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: myindex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: (index){
          setState(() {
            myindex=index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.home,),
            label: "home",

          ),
          BottomNavigationBarItem(icon: Icon(Icons.messenger_outline_sharp),
          label: 'Feeds'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.calendar),
          label:'Calender',
          ), BottomNavigationBarItem(icon: Icon(Icons.explore),
          label:'Explore',
          ), BottomNavigationBarItem(icon: Icon(CupertinoIcons.person),
          label:'Profile',
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class BottomNavExample extends StatefulWidget {
//   @override
//   _BottomNavExampleState createState() => _BottomNavExampleState();
// }
//
// class _BottomNavExampleState extends State<BottomNavExample> {
//   int _selectedIndex = 0;
//
//
//   final List<Widget> _pages = [
//     Center(child: Text('Home', style: TextStyle(fontSize: 25))),
//     Center(child: Text('Search', style: TextStyle(fontSize: 25))),
//     Center(child: Text('Profile', style: TextStyle(fontSize: 25))),
//     Center(child: Text('Profile', style: TextStyle(fontSize: 25))),
//     Center(child: Text('Profile', style: TextStyle(fontSize: 25))),
//   ];
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Bottom Navigation Example')),
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         selectedItemColor: Colors.blue,
//         unselectedItemColor: Colors.grey,
//         showSelectedLabels: true,
//         onTap: _onItemTapped,
//         iconSize: 20,
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(CupertinoIcons.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.hd),
//             label: 'Search',
//           ),
//           BottomNavigationBarItem(
//             icon: ColorFiltered(colorFilter: ColorFilter.mode( Colors.grey,
//     BlendMode.saturation,)) ,
//
//             label: 'Profile',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person),
//             label: 'Profile',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person),
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }
