import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset('assets/mtsnow_logo.png', height: 30),
              const SizedBox(width: 10),
              const Text(
                "MT Snow",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Row(
            children: [
              navButton(context, "Weather", "/"),
              navButton(context, "About", "/about"),
            ],
          )
        ],
      ),
    );
  }

  Widget navButton(BuildContext context, String text, String route) {
    return TextButton(
      onPressed: () => Navigator.pushNamed(context, route),
      child: Text(text, style: const TextStyle(color: Colors.white)),
    );
  }
}