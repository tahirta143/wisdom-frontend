import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:wisdom/verification/getcode.dart';

import '../welcome/sign up.dart';

class verification extends StatefulWidget {
  const verification({super.key});

  @override
  State<verification> createState() => _verificationState();
}

class _verificationState extends State<verification> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: Color(0xFFFFFFFF),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Center(child: Text("Step 3/4", style: TextStyle(fontSize: 14))),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.close),
          ),
        ],
      ),

      body: Column(
        children: [
          Container(
            height: 80,
            width: 390,
            // color: Colors.blue,
            // padding: EdgeInsets.all(16),
            // margin: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('WISDOM', style: TextStyle(fontSize: 28)),
                Text("& WELLNESS"),
              ],
            ),
          ),
          SizedBox(height: 50),
          Container(
            height: 450,
            width: 370,
            child: Column(
              children: [
                Text(
                  "Add Your Phone Number ",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text(
                  "Enter Your phone number in order to send you  ",
                  style: TextStyle(color: Colors.grey),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Your ",
                        style: TextStyle(color: Colors.grey),
                      ),
                      TextSpan(
                        text: " OTP  ",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      TextSpan(
                        text: "Security code",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 263,
                  width: 370,
                  child: Card(
                    elevation: 4,
                    color: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Text(
                            'Phone Number ',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: IntlPhoneField(
                            decoration: InputDecoration(
                              hintText: '0-000-000-0000 ',

                              border: OutlineInputBorder(
                                borderSide: BorderSide(
                                  width: 1,
                                  color: Colors.grey,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "YOUR PHONE NUMBER MUST CONTAIN",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            spacing: 8,
                            children: [
                              CircleAvatar(
                                radius: 7,
                                backgroundColor: Colors.grey[400],
                              ),

                              Text("An area code "),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            spacing: 8,
                            children: [
                              CircleAvatar(
                                radius: 7,
                                backgroundColor: Colors.grey[400],
                              ),

                              Text("Exactly 11 Numbers  "),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                RadioListTile(
                  value: 'select',
                  groupValue: slected,
                  title: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Terms and service ',
                          style: TextStyle(color: Colors.grey),
                        ),
                        TextSpan(
                          text: ' and ',
                          style: TextStyle(color: Colors.black),
                        ),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      slected = value.toString();
                    });
                  },
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => getcode()),
                    );
                  },
                  child: Text(
                    'Next Step',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        12,
                      ), // rounded corners
                    ),
                    fixedSize: Size(350, 50),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
