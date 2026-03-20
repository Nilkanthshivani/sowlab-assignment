import 'package:flutter/material.dart';
import 'signup_step4_screen.dart';

class SignupStep3Screen extends StatefulWidget {
  const SignupStep3Screen({super.key});

  @override
  State<SignupStep3Screen> createState() => _SignupStep3ScreenState();
}

class _SignupStep3ScreenState extends State<SignupStep3Screen> {
  final Color primaryColor = const Color(0xFFD36A4F);

  // ✅ Store selected days
  List<String> selectedDays = [];

  // ✅ Store selected time slots
  List<String> selectedTimes = [];

  // DAYS LIST
  final List<String> days = ["M", "T", "W", "Th", "F", "S", "Su"];

  // TIME LIST
  final List<String> times = [
    "8:00am - 10:00am",
    "10:00am - 1:00pm",
    "1:00pm - 4:00pm",
    "4:00pm - 7:00pm",
  ];

  // ✅ DAY BOX
  Widget dayBox(String day) {
    bool isSelected = selectedDays.contains(day);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedDays.remove(day);
          } else {
            selectedDays.add(day);
          }
        });
      },
      child: Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          day,
          style: TextStyle(color: isSelected ? Colors.white : Colors.black),
        ),
      ),
    );
  }

  // ✅ TIME BOX
  Widget timeBox(String time) {
    bool isSelected = selectedTimes.contains(time);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedTimes.remove(time);
          } else {
            selectedTimes.add(time);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          time,
          style: TextStyle(color: isSelected ? Colors.white : Colors.black),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("FarmerEats"),

              const SizedBox(height: 20),
              const Text("Signup 3 of 4"),

              const SizedBox(height: 10),
              const Text(
                "Business Hours",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),
              const Text(
                "Choose the hours your farm is open for pickups. This will allow customers to order deliveries.",
              ),

              const SizedBox(height: 20),

              // ✅ DAYS
              Wrap(children: days.map((e) => dayBox(e)).toList()),

              const SizedBox(height: 20),

              // ✅ TIMES
              Wrap(children: times.map((e) => timeBox(e)).toList()),

              const SizedBox(height: 40),

              // ✅ BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    // ✅ Debug print
                    print("Selected Days: $selectedDays");
                    print("Selected Times: $selectedTimes");

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SignupStep4Screen()),
                    );
                  },
                  child: const Text(
                    "Signup",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
