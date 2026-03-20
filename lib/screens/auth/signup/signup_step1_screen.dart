import 'package:flutter/material.dart';
import 'signup_step2_screen.dart';

class SignupStep1Screen extends StatelessWidget {
  SignupStep1Screen({super.key});

  final Color primaryColor = const Color(0xFFD36A4F);
  final Color fieldColor = const Color(0xFFF3F3F3);

  Widget input(String hint, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: fieldColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.grey),
          border: InputBorder.none,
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

            const SizedBox(height: 20),
            const Text("FarmerEats"),

            const SizedBox(height: 20),
            const Text("Signup 1 of 4", style: TextStyle(color: Colors.grey)),

            const SizedBox(height: 10),
            const Text("Welcome!",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),

            const SizedBox(height: 20),

            // Social icons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                social("assets/images/google.png"),
                social("assets/images/apple.png"),
                social("assets/images/facebook.png"),
              ],
            ),

            const SizedBox(height: 10),
            const Center(child: Text("or signup with")),

            const SizedBox(height: 20),

            input("Full Name", Icons.person),
            input("Email Address", Icons.email),
            input("Phone Number", Icons.phone),
            input("Password", Icons.lock),
            input("Re-enter Password", Icons.lock),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Login"),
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
                          builder: (_) => SignupStep2Screen()),
                    );
                  },
                  child: const Text("Continue"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget social(String path) {
    return Container(
      height: 45,
      width: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Center(child: Image.asset(path, height: 20)),
    );
  }
}