import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wisdom/verification/verfication.dart';
import 'package:wisdom/welcome/forget.dart';
import 'package:wisdom/welcome/login.dart';

final _formkey = GlobalKey<FormState>();

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

String slected = 'public';

class _signupState extends State<signup> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpasswordController =
      TextEditingController();
  bool _isobsecured = true;
  bool _obsecured = true;
  bool isValidGmail(String email) {
    final gmailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$');
    return gmailRegex.hasMatch(email);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: Color(0xFFFFFFFF),
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Center(child: Text('Step 1/4', style: TextStyle(fontSize: 14))),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.close),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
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
            Container(
              height: 680,
              width: 370,

              padding: EdgeInsets.all(12),
              margin: EdgeInsets.symmetric(vertical: 0, horizontal: 5),
              child: Form(
                key: _formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Sign Up",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    TextFormField(
                      controller: _nameController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        hintText: "Enter full name ",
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
                          return "please enter a valid name ";
                        } else {
                          return null;
                        }
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: "Enter your email ",
                        prefixIcon: Icon(Icons.email_outlined),
                        filled: true,
                        fillColor: Color(0xFFF5F5F5),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Email is required';
                        }else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$').hasMatch(value)) {
                          return 'Enter a valid Gmail address';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      obscureText: _isobsecured,
                      controller: _passwordController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "Enter password ",
                        prefixIcon: Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _isobsecured = !_isobsecured;
                            });
                          },
                          icon: Icon(
                            _isobsecured
                                ? Icons.visibility_off
                                : Icons.visibility,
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
                          return "please enter 6 digit password ";
                        } else {
                          return null;
                        }
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      obscureText: _obsecured,
                      controller: _confirmpasswordController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "Confirm password  ",
                        prefixIcon: Icon(Icons.lock_outlined),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obsecured = !_obsecured;
                            });
                          },
                          icon: Icon(
                            _obsecured
                                ? Icons.visibility_off
                                : Icons.visibility,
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
                          return "please enter a valid password ";
                        } else {
                          return null;
                        }
                      },
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> forget()));
                        },
                        child: Text(
                          'Forget your password?',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ),
                    RadioListTile(
                      value: 'public',
                      groupValue: slected,
                      title: Text(
                        "Terms of services and privacy policy ",
                        style: TextStyle(color: Colors.grey[500]),
                      ),
                      activeColor: Colors.blueAccent,
                      onChanged: (value) {
                        setState(() {
                          slected = value.toString();
                        });
                      },
                    ),
                    SizedBox(height: 5),
                    ElevatedButton(
                      onPressed: () {
                        if (_formkey.currentState!.validate()) ;
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => verification()),
                        );
                      },
                      child: Text('Sign Up'),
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
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(thickness: 1, color: Colors.grey),
                        ),
                        Padding(padding: EdgeInsets.symmetric(horizontal: 8)),
                        Container(
                          height: 23,
                          width: 30,
                          decoration: BoxDecoration(
                            border: Border.all(width: 1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text("OR", style: TextStyle(fontSize: 19)),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Divider(thickness: 1, color: Colors.grey),
                        ),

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
                            width: 39,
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
                        Text("Already have an Account ?"),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => login(),
                              ), // Redirect to SignIn
                            );
                          },
                          child: Text(
                            "Log In",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
