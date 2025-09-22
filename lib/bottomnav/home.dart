import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Home')),
        // leading: Icon(Icons.notifications_active_outlined),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_active_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 30),
            height: 435,
            child: Card(
              elevation: 1,
              child: Column(
                children: [
                  Row(
                    spacing: 5,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircleAvatar(

                          backgroundImage: AssetImage(
                            'asset/image/man.png',
                        ),),
                      ),
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text('victorcarraz139'),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Text('Loremipsum '),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 19),
                        child: Text('@victorcarraz139'),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text("1 hour ago"),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'asset/image/pic.png',
                      fit: BoxFit.cover,
                      width: 350,
                    ),
                  ),
                  Row(
                    spacing: 5,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 19),

                        child: Icon(CupertinoIcons.heart, size: 20),
                      ),
                      Icon(Icons.mode_comment_outlined, size: 20),
                      Icon(LucideIcons.share, size: 20),
                      SizedBox(width: 220),
                      Icon(CupertinoIcons.bookmark, size: 20),
                    ],
                  ),
                  SizedBox(height: 5,),
                  Padding(
                    padding: const EdgeInsets.only(right: 255),
                    child: RichText(
                      text: TextSpan(
                        text: '1.3k ',
                        style: TextStyle(color: Colors.black),
                        children: <TextSpan>[
                          TextSpan(
                            text: 'views ',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),SizedBox(height: 5,),
                  Padding(
                    padding: const EdgeInsets.only(right: 50),
                    child: Text(
                      'Victor carraz feel chill for helping the poor',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 5,),
                  Row(
                    spacing: 162,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('2.4k likes', style: TextStyle(color: Colors.grey)),

                      Text(
                        '208 Comments',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 250),
                    child: Text(
                      '2 days ago',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            child:Card(
              elevation: 3,
              child:Column(
                children: [
                  Row(
                    spacing: 5,
                    children: [
                      CircleAvatar( backgroundImage: AssetImage(
                        'asset/image/man.png',

                      ),),
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 13),
                            child: Text('victorcarraz139'),
                          ),
                          Text('Loremipsum '),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 19),
                        child: Text('@victorcarraz139'),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text("2 hour ago"),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'asset/image/pic2.png',
                      fit: BoxFit.cover,
                      width: 350,
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
