import 'package:flutter/material.dart';
import '../widgets/navbar.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔥 DIFFERENT BACKGROUND
          Positioned.fill(
            child: Image.asset(
              'assets/about-bg.png',
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: Container(
              color: const Color.fromRGBO(10, 16, 26, 0.68),
            ),
          ),

          Column(
            children: [
              const Navbar(),

              const SizedBox(height: 40),

              const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  "MT Snow is a web application that provides weather forecasts and snow conditions for ski areas across Montana.\n\n"
                  "My name is Bridger Fiore and I am a computer science student at the University of Montana.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}