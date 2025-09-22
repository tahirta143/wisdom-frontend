import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:wisdom/payment/subscruption.dart';

class getcode extends StatefulWidget {
  const getcode({super.key});

  @override
  State<getcode> createState() => _getcodeState();
}

class _getcodeState extends State<getcode> {
  TextEditingController controller = TextEditingController();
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
        title: Center(child: Text("Step 4/4", style: TextStyle(fontSize: 14))),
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
          SizedBox(height: 51),
          Container(
            height: 330,
            width: 370,
            child: Column(
              children: [
                Text(
                  'Enter Your verification Code',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
                ),
                Text('Enter your 4 Digit number that we send '),
                Text('to (+27)4-576-768-8996'),
                SizedBox(height: 10),
                Card(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: PinCodeTextField(

                      onChanged: (value) {},
                      length: 4,
                      appContext: context,
                      controller: controller,
                      cursorHeight: 19,
                      enableActiveFill: true,
                      textStyle: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.normal,
                        color: Colors.blue,
                      ),
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.underline,
                        fieldWidth: 60,
                        inactiveColor: Colors.grey,
                        selectedColor: Colors.white,
                        activeFillColor: Colors.white,
                        selectedFillColor: Colors.white,
                        inactiveFillColor: Colors.white,
                        borderWidth: 1,
                        borderRadius: BorderRadius.circular(8),

                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ),

                SizedBox(height: 25),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> subscruption()));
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
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't Receive Anything?"),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Resend Code",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
