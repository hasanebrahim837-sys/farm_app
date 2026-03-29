import 'package:flutter/material.dart';
import 'Homescreen.dart';

class OnboardingData {
  final String emoji;
  final String title;
  final String? subtitle;
  final List<String> features;
  final Color bgColor;
  final Color textColor;
  final bool isLastPage;

  OnboardingData({
    required this.emoji,
    required this.title,
    this.subtitle,
    required this.features,
    required this.bgColor,
    required this.textColor,
    required this.isLastPage,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _pages = [
    OnboardingData(
      emoji: '🐄🌿',
      title: 'What Does\nThis App Do?',
      features: [
        'Helps diagnose common livestock health issues',
        'Provides guidance for crop care and protection',
      ],
      bgColor: Colors.white,
      textColor: Colors.black,
      isLastPage: false,
    ),
    OnboardingData(
      emoji: '☀️🛡️',
      title: 'How Can It\nHelp You?',
      features: [
        'Feeding and protection recommendations',
        'Early alerts for weather and disease risks',
      ],
      bgColor: Colors.white,
      textColor: Colors.black,
      isLastPage: false,
    ),
    OnboardingData(
      emoji: '🔍🌿',
      title: 'The Role of\nArtificial Intelligence',
      subtitle:
      'The smart assistant asks simple questions and provides step-by-step recommendations.',
      features: [],
      bgColor: const Color(0xFFF5F0E8),
      textColor: const Color(0xFF2C1A0E),
      isLastPage: true,
    ),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _goToHome();
    }
  }

  void _goToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pages[_currentPage].bgColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Skip button (only on last page)
            if (_pages[_currentPage].isLastPage)
              Positioned(
                top: 16,
                right: 20,
                child: TextButton(
                  onPressed: _goToHome,
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: _pages[_currentPage].textColor,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

            Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    onPageChanged: (i) => setState(() => _currentPage = i),
                    itemCount: _pages.length,
                    itemBuilder: (context, index) {
                      return _buildPage(_pages[index]);
                    },
                  ),
                ),

                _buildDots(),
                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4CAF50),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        _pages[_currentPage].isLastPage
                            ? 'Enter the App'
                            : 'Next',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingData data) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              color: data.bgColor == Colors.white
                  ? Colors.grey.shade100
                  : const Color(0xFFEAE3D5),
              borderRadius: BorderRadius.circular(90),
            ),
            child: Center(
              child: Text(
                data.emoji,
                style: const TextStyle(fontSize: 70),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: data.textColor,
              fontSize: 30,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 20),
          if (data.subtitle != null)
            Text(
              data.subtitle!,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: data.textColor.withOpacity(0.7),
                fontSize: 16,
                height: 1.6,
              ),
            ),
          ...data.features.map((f) => _buildFeatureItem(f, data.textColor)),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String text, Color textColor) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Color(0xFF4CAF50),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 14),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: textColor, fontSize: 15, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_pages.length, (i) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: _currentPage == i ? 24 : 10,
          height: 10,
          decoration: BoxDecoration(
            color: _currentPage == i
                ? const Color(0xFF4CAF50)
                : Colors.grey.shade400,
            borderRadius: BorderRadius.circular(5),
          ),
        );
      }),
    );
  }
}