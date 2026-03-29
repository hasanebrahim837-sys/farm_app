import 'package:flutter/material.dart';
import 'Onboardingscreen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6BAF97),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 2),

            // ── العنوان ──
            const Text(
              'Welcome to',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Smart Farm\nAssistant',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                height: 1.25,
              ),
            ),

            const Spacer(flex: 1),

            // ── صورة البقرة ──
            // ⚠️ غيّر 'cow.png' لاسم ملف صورتك الحقيقي
            Image.asset(
              'assets/images/cow.jpeg',
              width: 260,
              height: 230,
              fit: BoxFit.contain,
            ),

            const Spacer(flex: 1),

            // ── النص التوضيحي ──
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: Text(
                'Your complete guide\nto healthier livestock\nand abundant crops',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  height: 1.6,
                ),
              ),
            ),

            const Spacer(flex: 2),

            // ── زر Get Start ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 70),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const OnboardingScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E6B52),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Get Start',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}