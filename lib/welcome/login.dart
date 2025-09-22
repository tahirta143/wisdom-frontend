import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wisdom/verification/verfication.dart';

final _formkey = GlobalKey<FormState>();

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obsecured = true;
  bool isValidGmail(String email) {
    final gmailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$');
    return gmailRegex.hasMatch(email);
  }
  // bool obscureText =true;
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
        title: Center(child: Text("Step 2/4", style: TextStyle(fontSize: 14))),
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
            height: 124,
            width: 390,
            // padding: EdgeInsets.all(16),
            // margin: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'WISDOM',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                Text("& WELLNESS"),
                Text(
                  "Welcome to Your Journey of ",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  "Wisdom and Wellness",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  'Continue to Sign In',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ],
            ),
          ),
          SizedBox(height: 50),
          Container(
            height: 320,
            width: 370,

            padding: EdgeInsets.all(12),
            margin: EdgeInsets.symmetric(vertical: 0, horizontal: 5),
            child: Form(
              key: _formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Sign In",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintText: "Enter email ",
                      prefixIcon: Icon(Icons.perm_identity_outlined),
                      filled: true,
                      fillColor: Color(0xFFF5F5F5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "please enter a valid email ";
                      } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$').hasMatch(value)) {
    return 'Enter a valid Gmail address';
    }
                        return null;
                      }

                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    obscureText: _obsecured,
                    controller: _passwordController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Enter password ",
                      prefixIcon: Icon(Icons.lock_outlined),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obsecured = !_obsecured;
                          });
                        },
                        icon: Icon(
                          _obsecured ? Icons.visibility_off : Icons.visibility,
                        ),
                      ),
                      filled: true,
                      fillColor: Color(0xFFF5F5F5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'enter correct password ';
                      }
                      return null;
                    },
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forget Your password",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                  SizedBox(height: 7),
                  ElevatedButton(
                    onPressed: () {
                      if (_formkey.currentState!.validate()) ;

                    },
                    child: Text(
                      'Sign In',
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
          ),
          Row(
            children: [
              Expanded(child: Divider(thickness: 1, color: Colors.grey)),
              Padding(padding: EdgeInsets.symmetric(horizontal: 8)),
              Container(
                height: 26,
                width: 30,
                decoration: BoxDecoration(
                  border: Border.all(width: 1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text("OR", style: TextStyle(fontSize: 19)),
              ),
              SizedBox(width: 10),
              Expanded(child: Divider(thickness: 1, color: Colors.grey)),

              // Padding(padding: EdgeInsets.symmetric(horizontal: 8))
            ],
          ),
          Row(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {},
                icon: Image.asset(
                  "asset/image/icon.png",
                  height: 30,
                  width: 30,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Image.asset(
                  "asset/image/face.png",
                  height: 30,
                  width: 30,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("don't have an Account? "),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Sign Up", style: TextStyle(color: Colors.grey)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
