import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class feeds extends StatefulWidget {
  const feeds({super.key});

  @override
  State<feeds> createState() => _feedsState();
}

class _feedsState extends State<feeds> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Exclusive content ',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)),
        // leading: Icon(Icons.notifications_active_outlined),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,

            children: [
              Container(
                height: 34,
                child: TextButton(onPressed: (){}, child: Text('Healing Edition',style: TextStyle(color: Colors.black),),style: TextButton.styleFrom(
                  backgroundColor: Colors.pink[100],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),),
              ),
              Container(
                height: 34,
                child: TextButton(onPressed: (){},style: TextButton.styleFrom(
                    backgroundColor: Colors.pink[100],
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                    )
                ), child: Text('Conversational',style: TextStyle(color: Colors.black),)),
              ), Container(
                height: 34,
                child: TextButton(onPressed: (){},style: TextButton.styleFrom(
                    backgroundColor: Colors.pink[100],
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                    )
                ), child: Text('Sports',style: TextStyle(color: Colors.black)),),
              )
            ],
          ),
          SizedBox(height: 8,),
          Container(
            height: 330,
            width: 420,
            // padding: EdgeInsets.symmetric(horizontal: 5,vertical: 0),
            color: Colors.white,


              child: Image.asset(
                'asset/image/people.png',
                fit: BoxFit.cover,

              ),


          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black26.withOpacity(0.9),
                ],
              ),
            ),
            child: Row(
              children: [
                Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Title ",style: TextStyle(fontSize: 19,color: Colors.white),),
                        Text('Lorem ipsum dolor sit amet lorem ipsum',style: TextStyle(color: Colors.white),)
                      ],
                    )),
                Icon(Icons.arrow_forward_ios,size: 20,)
              ],
            ),
          ),
          Container(
            height: 226,
            width: 396,
            child: Image.asset(
              'asset/image/people.png',
              fit: BoxFit.cover,
              width: 350,
            ),
          )
        ],
      ),
    );
  }
}

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class settings extends StatefulWidget {
//   const settings({super.key});
//
//   @override
//   State<settings> createState() => _settingsState();
// }
//
// class _settingsState extends State<settings> {
//   bool isSwitched = false;
//   bool isDark = false;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Setting')),
//       body: Column(
//         children: [
//           Container(
//             height: 180,
//             child: Card(
//
//               // color: Colors.blueAccent,
//
//               margin: EdgeInsets.symmetric(horizontal: 10,vertical: 15),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(height: 20,),
//                   Row(
//                     spacing: 120,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text("Notification ON/OFF",style: TextStyle(fontSize: 18),),
//                       Switch(
//                         value: isSwitched,
//                         onChanged: (value) {
//                           setState(() {
//                             isSwitched = value;
//                           });
//                         },
//                         activeColor: Colors.blueAccent,
//                       ),
//                     ],
//                   ),
//                   Row(
//                     spacing: 180,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text("Theme Mode",style: TextStyle(fontSize: 18),),
//                       Switch(
//                         value: isDark,
//                         onChanged: (value) {
//                           setState(() {
//                             isDark = value;
//                           });
//                         },
//                         activeColor: Colors.blueAccent,
//                       ),
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           ),
//
//         ],
//       ),
//     );
//   }
// }
