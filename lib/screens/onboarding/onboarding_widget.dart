import 'package:flutter/material.dart';
import '../../models/onboarding_model.dart';

class OnboardingWidget extends StatelessWidget {

  final OnboardingModel data;

  const OnboardingWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(20),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Image.asset(
            data.image,
            height: 280,
          ),

          const SizedBox(height: 30),

          Text(
            data.title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            data.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),

        ],
      ),
    );
  }
}