import 'package:flutter/material.dart';
import 'signup_step3_screen.dart';

class SignupStep2Screen extends StatelessWidget {
  SignupStep2Screen({super.key});

  final Color primaryColor = const Color(0xFFD36A4F);
  final Color fieldColor = const Color(0xFFF3F3F3);

  Widget input(String hint) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: fieldColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          prefixIcon: const Icon(Icons.location_on, color: Colors.grey),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text("FarmerEats"),

            const SizedBox(height: 20),
            const Text("Signup 2 of 4", style: TextStyle(color: Colors.grey)),

            const SizedBox(height: 10),
            const Text("Farm Info",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),

            const SizedBox(height: 20),

            input("Business Name"),
            input("Informal Name"),
            input("Street Address"),
            input("City"),
            input("State"),
            input("Zip Code"),

            const Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => SignupStep3Screen()),
                );
              },
              child: const Text("Continue"),
            )
          ],
        ),
      ),
    );
  }
}