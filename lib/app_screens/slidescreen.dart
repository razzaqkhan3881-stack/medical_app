import 'package:flutter/material.dart';
import 'package:medical_app/app_screens/login/getloginstartscreen.dart';

class SlideScreen extends StatefulWidget {
  const SlideScreen({super.key});

  @override
  State<SlideScreen> createState() => _SlideScreenState();
}

class _SlideScreenState extends State<SlideScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _slides = [
    {
      'image': 'assets/images/DoctorRazzaq3.png',
      'text': 'Consult with the best doctors you trust',
    },
    {
      'image': 'assets/images/DoctorRazzaq4.png',
      'text': 'Find a lot of specialists doctors in one place',
    },
    {
      'image': 'assets/images/DoctorRazzaq5.png',
      'text': 'Get connected with our online consultation',
    },
  ];

  void _nextPage() {
    if (_currentPage < _slides.length - 1) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return GetLogin();
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Stack(
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        _slides[index]['image']!,
                        height: 400,
                        width: MediaQuery.of(context).size.width,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 20),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          _slides[index]['text']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              // Line segments indicator
              Positioned(
                bottom: 20,
                left: 20,
                child: Row(
                  children: List.generate(
                    _slides.length,
                    (index) => Container(
                      margin: const EdgeInsets.only(right: 6),
                      width: 30,
                      height: 6,
                      decoration: BoxDecoration(
                        color: _currentPage >= index
                            ? Colors.green
                            : Colors.green.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 2, 119, 107),
        onPressed: _nextPage,
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }
}
