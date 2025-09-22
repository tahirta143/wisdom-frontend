import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wisdom/bottomnav/bottomnavigation.dart';

class payment extends StatefulWidget {
  const payment({super.key});

  @override
  State<payment> createState() => _paymentState();
}

class _paymentState extends State<payment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Center(
          child: Text(
            "Payment and Checkout",
            style: TextStyle(fontSize: 18, color: Colors.black),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            height: 100,
            width: 390,
            // color: Colors.blue,
            // padding: EdgeInsets.all(16),
            margin: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('WISDOM', style: TextStyle(fontSize: 28)),
                Text("& WELLNESS"),
              ],
            ),
          ),
          Container(
            height: 176,
            width: 320,
            child: Column(
              children: [
                Text(
                  'A digital receipt will be sent to ',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text(
                  ' your Email ',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text('Enter your code below to get'),
                Text('started'),
                SizedBox(height: 17),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Enter promo code",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),

                      borderSide: BorderSide(color: Colors.blue),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 18,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 18,
            children: [
              Container(
                height: 50,
                width: 160,
                child: ElevatedButton(onPressed: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> bottomnavigation()));
                }, child: Text('Pay now'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // rounded corners
                    ),
                    fixedSize: Size(350, 50),
                  ),),
              ),
              Container(
                height: 50,
                width: 160,
                child: ElevatedButton(onPressed: (){}, child: Text('Pay now'),
                  style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[600],
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12), // rounded corners
                  ),
                  fixedSize: Size(350, 50),
                ),
                ),
              ),

            ],
          ),
          SizedBox(height: 10,),
          Center(child: Text('Your payment is secure &', style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blue),)),
          Center(child: Text(' We protect your data', style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blue),))
        ],
      ),
    );
  }
}
