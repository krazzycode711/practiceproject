import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LogisticsLoader extends StatelessWidget {
  final String message;

  const LogisticsLoader({Key? key, this.message = "Processing your request..."}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Dark transparent background to prevent interactions
        Positioned.fill(
          child: Container(
            color: Colors.black.withOpacity(0.3), // Adjust transparency as needed
          ),
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Takes only required space
              children: [
                Lottie.asset(
                  'assets/lottiefiles/slack_app_loader.json', // Your loader animation
                  width: 120,
                  height: 120,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white, // Changed to white for better visibility
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
