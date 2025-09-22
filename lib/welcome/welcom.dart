import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wisdom/welcome/login.dart';
import 'package:wisdom/welcome/sign%20up.dart';

class welcome extends StatefulWidget {
  const welcome({super.key});

  @override
  State<welcome> createState() => _welcomeState();
}

class _welcomeState extends State<welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.tealAccent[100],
      body: SafeArea(
        child: Column(
          children: [
            Spacer(), // Pushes the text to vertical center
            Center(
              child: Text(
                'WISDOM',
                style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold),
                
              ),

            ),
            Center(
              child: Text('& WELLNESS',style: TextStyle(fontSize: 20,color: Colors.white),),
            ),
            Spacer(), // Pushes buttons to the bottom
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => signup()), // Redirect to SignIn
                    );
                  },
                  child: Text('Sign up'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // rounded corners
                    ),
                    fixedSize: Size(150, 50),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => login()));
                  },
                  child: Text('Login'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // rounded corners
                    ),
                    fixedSize: Size(150, 50),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20), // Space from bottom
          ],
        ),
      ),
    )
    ;
  }
}
