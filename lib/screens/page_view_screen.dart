import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:podkes_app/screens/nav_bar_screen.dart';
import 'package:podkes_app/feature_profile/widgets/on_boarding_widget.dart';

class PageViewScreen extends StatefulWidget {
  const PageViewScreen({super.key});

  @override
  State<PageViewScreen> createState() => _PageViewScreenState();
}

class _PageViewScreenState extends State<PageViewScreen> {
  PageController controller = PageController();
  double currentPage = 0;
  List<Map<String, String>> pages = [
    {
      "image": "assets/Group 1090.png",
      "title": "Podkes",
      "subtitle":
          "A podcast is an episodic series of spoken word \ndigital audio files that a user can download to a \npersonal device for easy listening.",
    },
    {
      "image": "assets/Group 1090.png",
      "title": "Podkes",
      "subtitle":
          "A podcast is an episodic series of spoken word \ndigital audio files that a user can download to a \npersonal device for easy listening.",
    },
    {
      "image": "assets/Group 1090.png",
      "title": "Podkes",
      "subtitle":
          "A podcast is an episodic series of spoken word \ndigital audio files that a user can download to a \npersonal device for easy listening.",
    },
  ];

  void nextPage() {
    if (currentPage < pages.length - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const NavBarScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: controller,
              itemCount: pages.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index.toDouble();
                });
              },
              itemBuilder: (context, index) {
                final page = pages[index];
                return OnboardingPage(
                  image: page["image"]!,
                  title: page["title"]!,
                  subtitle: page["subtitle"]!,
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 60),
            child: DotsIndicator(
              dotsCount: pages.length,
              position: currentPage,
              decorator: DotsDecorator(
                size: const Size.square(9.0),
                activeSize: const Size(18.0, 9.0),
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: SizedBox(
              width: 70,
              height: 70,
              child: ElevatedButton(
                onPressed: nextPage,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Icon(Icons.arrow_forward, size: 30, weight: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
