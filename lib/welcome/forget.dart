import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wisdom/welcome/code.dart';
final _formkey = GlobalKey<FormState>();
class forget extends StatefulWidget {
  const forget({super.key});

  @override
  State<forget> createState() => _forgetState();
}

class _forgetState extends State<forget> {
  TextEditingController _emailController =TextEditingController();
  bool isValidGmail(String email) {
    final gmailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$');
    return gmailRegex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),
      body: Column(
        children: [
          Container(
            height: 103,
            width: 370,
            // color: Colors.blue,
            // padding: EdgeInsets.all(8),
            margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
            child: Column(children: [
              Text(
                'WISDOM',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              Text("& WELLNESS"),
            ],
            ),
          ),
          Container(
            height: 230,
            width: 370,
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  Text("Forget Your password ",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 23),),
                  SizedBox(height: 20,),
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
                  SizedBox(height: 30,),
                  ElevatedButton(
                    onPressed: () {
                      if (_formkey.currentState!.validate()) ;
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => code()),
                      );
                    },

                    child: Text('Send code'),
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
          )
        ],
      ),

    );
  }
}
