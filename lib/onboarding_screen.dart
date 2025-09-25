import 'package:flutter/material.dart';
import 'package:medu_soft/sign_in_sign_up_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // PageView for onboarding screens
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            children: [
              buildPage('image/1.png', '' ),
              buildPage('image/Splash Screen (3).png', 'Empowering Health with Technology'),
              buildPage('image/3.png', 'Empowering Health with Technology'),
              buildPage('image/4.png', 'Empowering Health with Technology'),
            ],
          ),

          // Bottom Navigation Controls
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Skip button
                TextButton(
                  onPressed: () {
                    _controller.jumpToPage(3);
                  },
                  child: const Text('Skip'),
                ),

                // Page indicators
                Row(
                  children: List.generate(
                    4,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: currentPage == index
                            ? Colors.white10
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),

                // Next / Get Started button
                TextButton(
                  onPressed: () {
                    // print('object');
                    if (currentPage == 3) {
                      print('object');
                       Navigator.of(context).push(MaterialPageRoute(builder: (context) =>SignInSignUpScreen()));
                      // Navigator.pushReplacementNamed(context, '/signin');
                    } else {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    }
                  },
                  child: Text(currentPage == 3 ? 'Get Started' : 'Next'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPage(String imagePath, String title) {
    return Container(
      color: Colors.white,
      // padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Stack(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, fit: BoxFit.cover, width: MediaQuery.of(context).size.width,),
          const SizedBox(height: 24),

          Center(
          
            child:  Text(
            title,
          
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),)
        
        ],
      ),
    );
  }
}

