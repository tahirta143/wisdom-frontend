import 'package:flutter/material.dart';
import 'package:wisdom/welcome/welcom.dart';


class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController _pageController = PageController();
  int currentPage = 0;

  List<Map<String, String>> onboardingData = [
    {
      // "image": "assets/images/blind.jpg",
      // "title": "Navigate with your",
      // "highlight": "voice",
      "description":
      "Embrace Wellness with Every step tools and support to enrich Your life's Journey .",
    },
    {
      // "image": "assets/images/scan.jpg",
      // "title": "See the world through",
      // "highlight": "sound",
      "description":
      "Discover a Community of growth Connect ,learn, and thrive with like-minded women. ",
    },
    {
      // "image": "assets/images/sos.jpg",
      // "title": "Instant support when you need",
      // "highlight": "help",
      "description":
      " Navigate life with confidence Join our Community and empower Your everyday with ",
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD4EDE6),
      body: Column(
        children: [
          // PageView for Swiping
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: onboardingData.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) => OnboardingContent(
                // image: onboardingData[index]["image"]!,
                // title: onboardingData[index]["title"]!,
                // highlight: onboardingData[index]["highlight"]!,
                description: onboardingData[index]["description"]!,
              ),
            ),
          ),

          // Dot Indicator & Button
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              children: [
                // Dots Indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    onboardingData.length,
                        (index) => buildDot(index == currentPage),
                  ),
                ),
                SizedBox(height: 20),

                // Next or Get Started Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (currentPage == onboardingData.length - 1) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => welcome()), // Redirect to SignIn
                        );                      } else {
                        _pageController.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.ease,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[400],
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      currentPage == onboardingData.length - 1 ? "Get Started" : "Continue",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDot(bool isActive) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4),
      height: 6,
      width: isActive ? 18 : 6,
      decoration: BoxDecoration(
        color: isActive ? Colors.black : Colors.grey,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

// Onboarding Content Widget
class OnboardingContent extends StatelessWidget {
  final String description;

  const OnboardingContent({
    // required this.image,
    // required this.title,
    // required this.highlight,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Image Section
        Container(

          margin: EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: Colors.blueGrey,


            // ],
          ),
          // child: ClipRRect(
          //   borderRadius: BorderRadius.vertical(
          //     bottom: Radius.circular(30),
          //   ),
          //
          // ),
        ),


        // Text Content
        Expanded(
          child: Container(
            // width: double.infinity,
            // padding: EdgeInsets.symmetric(horizontal: 32, vertical: 30),
            // decoration: BoxDecoration(
            //   color: Colors.white,
            //   borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            // ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3),

                ),

                SizedBox(height: 15),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    description,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
