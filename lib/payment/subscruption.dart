import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:u_credit_card/u_credit_card.dart';
import 'package:wisdom/payment/payment.dart';

class subscruption extends StatefulWidget {
  const subscruption({super.key});

  @override
  State<subscruption> createState() => _subscruptionState();
}

class _subscruptionState extends State<subscruption> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Color(0xFF91cdbd)),
        ),
        title: Center(
          child: Text(
            "Subscription Plan",
            style: TextStyle(fontSize: 18, color: Color(0xFF91cdbd)),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.settings, color: Color(0xFF91cdbd)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          // color: Colors.blue,
          margin: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 8,
                children: [
                  Icon(Icons.diamond_outlined),
                  Text('Premium Access '),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "R175/M",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF91cdbd),
                  ),
                ),
              ),
              Row(
                spacing: 8,
                children: [
                  Icon(LucideIcons.checkCircle),
                  Text(
                    'Exclusive Content ',
                    style: TextStyle(color: Color(0xFF91cdbd)),
                  ),
                ],
              ),
              Row(
                spacing: 8,
                children: [
                  Icon(LucideIcons.checkCircle),
                  Text(
                    'Membership only live streams ',
                    style: TextStyle(color: Color(0xFF91cdbd)),
                  ),
                ],
              ),
              Row(
                spacing: 8,
                children: [
                  Icon(LucideIcons.checkCircle),
                  Text(
                    'First Right to hubs activities and events  ',
                    style: TextStyle(color: Color(0xFF91cdbd)),
                  ),
                ],
              ),
              Row(
                spacing: 8,
                children: [
                  Icon(LucideIcons.checkCircle),
                  Text(
                    'Exclusive behind the scenes content ',
                    style: TextStyle(color: Color(0xFF91cdbd)),
                  ),
                ],
              ),

              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 25,
                children: [
                  Container(
                    // color: Colors.blue,
                    child: Row(
                      children: [
                        Icon(LucideIcons.banknote),
                        SizedBox(width: 5),
                        Text(
                          "Payment Methods",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(width: 10,),
                  Container(
                    child: TextButton.icon(
                      onPressed: () {},
                      label: Text(
                        'Add New Payment',
                        style: TextStyle(
                          color: Color(0xFF91cdbd),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      icon: Icon(Icons.add, color: Color(0xFF91cdbd)),
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 3,
                children: [
                  Icon(LucideIcons.link),
                  Text(
                    "Pay with",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 18),
              Center(
                child: CreditCardUi(
                  // width: 290,
                  cardHolderFullName: 'John Doe',
                  cardNumber: '1234567812345678',
                  validFrom: '01/23',
                  validThru: '01/28',
                  topLeftColor: Color(0xFFdba239),
                  doesSupportNfc: true,
                  placeNfcIconAtTheEnd: true,
                  cardType: CardType.credit,
                  cardProviderLogo: Image.asset(
                    "asset/image/master.png",
                    height: 40,
                    width: 40,
                  ),
                  cardProviderLogoPosition: CardProviderLogoPosition.right,
                  // showBalance: true,
                  // balance: 128.32434343,
                  // autoHideBalance: true,
                  enableFlipping: true, // 👈 Enables the flipping
                  cvvNumber:
                      '123', // 👈 CVV number to be shown on the back of the card
                ),
              ),
              SizedBox(height: 14),
              Text("Name on Card"),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 14),
              Text("Card Number "),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 14),
              Text("Expiry date"),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 14),
              Text("cvc"),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 14),
              Text("zip code"),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 14),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text('Redeem Promotional Code',style: TextStyle(fontWeight: FontWeight.bold),),

                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> payment()));
                },
                child: Text(
                  'Continue',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[300],
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12), // rounded corners
                  ),
                  fixedSize: Size(350, 50),
                ),
              ),
              SizedBox(height: 10,),
              Center(child: Text('Your payment is secure &', style: TextStyle(fontWeight: FontWeight.bold),)),
              Center(child: Text(' We protect your data', style: TextStyle(fontWeight: FontWeight.bold),))
            ],
          ),
        ),
      ),
    );
  }
}
