import 'package:flutter/material.dart';
import 'package:sowlab/screens/auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentIndex = 0;

  final List onboardingData = [
    {
      "image": "assets/images/onboarding1.png",
      "title": "Quality",
      "description":
          "Find high quality products directly from farmers with reliable sourcing.",
    },
    {
      "image": "assets/images/onboarding2.png",
      "title": "Convenient",
      "description":
          "Buy fresh products easily and get them delivered directly to your home.",
    },
    {
      "image": "assets/images/onboarding3.png",
      "title": "Local",
      "description":
          "Support local farmers and help strengthen the local community.",
    },
  ];

  Color getButtonColor() {
    if (currentIndex == 0) {
      return Colors.green;
    } else if (currentIndex == 1) {
      return Colors.red;
    } else {
      return Colors.orange;
    }
  }

  Color getTopColor(int index) {
    if (index == 0) {
      return Colors.green.shade300;
    } else if (index == 1) {
      return Colors.red.shade300;
    } else {
      return Colors.orange.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: controller,
        itemCount: onboardingData.length,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          return Column(
            children: [
              // TOP IMAGE AREA
              Expanded(
                flex: 4,
                child: Container(
                  width: double.infinity,
                  color: getTopColor(index),
                  child: Center(
                    child: Image.asset(
                      onboardingData[index]["image"],
                      height: 250,
                    ),
                  ),
                ),
              ),

              // BOTTOM CONTENT
              Expanded(
                flex: 5,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(35),
                      topRight: Radius.circular(35),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        onboardingData[index]["title"],
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        onboardingData[index]["description"],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 25),

                      // DOT INDICATOR
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(onboardingData.length, (i) {
                          bool isActive = currentIndex == i;

                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: isActive ? 14 : 8,
                            height: isActive ? 14 : 8,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? getButtonColor()
                                  : Colors.grey.shade400,
                              shape: BoxShape.circle,
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 30),

                      // JOIN BUTTON
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: getButtonColor(),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            "Join the movement",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                        child: const Text("Login"),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
