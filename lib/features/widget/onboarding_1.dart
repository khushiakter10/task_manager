
import 'package:flutter/material.dart';
import 'package:task_manager/auth/log_in/presentation/log_in_screen.dart';
import 'package:task_manager/common_widgets/custom_button_widget.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "title": 'Manage Everything in One Place',
      "description":
      'Create, categorize, and keep track of all your personal\nand work tasks effortlessly — right from your\ndashboard.',
      "image": "assets/images/image.png",
    },
    {
      "title": 'Focus on What Matters Most',
      "description":
      'Set priorities, add deadlines, and sort tasks by\nimportance so you can tackle what truly moves you\nforward.',
      "image": "assets/images/onboarding2image.png",
    },
    {
      "title": 'Visualize Progress, Stay on Track',
      "description":
      "Monitor completed tasks, ongoing projects, and\nupcoming deadlines — all in a clear, visual format.",
      "image": "assets/images/onboarding3image.png",
    },
  ];

  void _nextPage() {
    if (_currentPage < _onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) =>  LogInScreen()),
      );
    }
  }

  void _skipOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) =>  LogInScreen()),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                    },
                    child: Image.asset(
                      'assets/images/blackarrow.png',
                      width: 32,
                      height: 32,
                    ),
                  ),

                    Spacer(),

                  TextButton(
                    onPressed: _skipOnboarding,
                    child:  Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF84C000),
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                ],
              ),
            ),


            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding:  EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          _onboardingData[index]["image"]!,
                          height: 280,
                          width: 280,
                          fit: BoxFit.contain,
                        ),
                         SizedBox(height: 40),
                        Text(
                          _onboardingData[index]["title"]!,
                          textAlign: TextAlign.center,
                          style:  TextStyle(
                            fontSize: 22,
                            color: Color(0xFF111827),
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                          ),
                        ),
                         SizedBox(height: 16),
                        Text(
                          _onboardingData[index]["description"]!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                            fontFamily: 'Poppins',
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _onboardingData.length,
                    (index) => AnimatedContainer(
                  duration:  Duration(milliseconds: 300),
                  margin:  EdgeInsets.symmetric(horizontal: 6),
                  width: _currentPage == index ? 24 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ?  Color(0xFF84C000)
                        : Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),

             SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomWidget(
                text: _currentPage == _onboardingData.length - 1
                    ? 'Get Started'
                    : 'Next',
                image: 'assets/images/imageiconss.png',
                onPressed: _nextPage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


