import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:sowlab/services/api_service.dart';
import 'signup_success_screen.dart';
import 'package:sowlab/services/api_service.dart';
import 'package:sowlab/models/register_model.dart';

class SignupStep4Screen extends StatefulWidget {
  const SignupStep4Screen({super.key});

  @override
  State<SignupStep4Screen> createState() => _SignupStep4ScreenState();
}

class _SignupStep4ScreenState extends State<SignupStep4Screen> {
  final Color primaryColor = const Color(0xFFD36A4F);

  PlatformFile? selectedFile;

  // TEMP DATA (replace later with actual data)
  List<String> selectedDays = ["M"];
  List<String> selectedTimes = ["10:00am - 1:00pm"];

  // FILE PICKER
  Future pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.any,
    );

    if (result != null) {
      setState(() {
        selectedFile = result.files.first;
      });

      print("Selected File: ${selectedFile!.name}");
    }
  }

  // CREATE BUSINESS HOURS MAP
  Map<String, dynamic> createBusinessHours() {
    Map<String, dynamic> businessHours = {};

    for (var day in selectedDays) {
      String fullDay = "";

      if (day == "M") fullDay = "Monday";
      if (day == "T") fullDay = "Tuesday";
      if (day == "W") fullDay = "Wednesday";
      if (day == "Th") fullDay = "Thursday";
      if (day == "F") fullDay = "Friday";
      if (day == "S") fullDay = "Saturday";
      if (day == "Su") fullDay = "Sunday";

      businessHours[fullDay] = selectedTimes;
    }

    return businessHours;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("FarmerEats"),

              const SizedBox(height: 20),
              const Text("Signup 4 of 4"),

              const SizedBox(height: 10),
              const Text(
                "Verification",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              const Text(
                "Attach proof of Department of Agriculture registrations i.e. Florida Fresh, USDA Approved, USDA Organic.",
              ),

              const SizedBox(height: 20),

              // FILE PICKER UI
              GestureDetector(
                onTap: pickFile,
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey.shade200,
                  ),
                  child: Center(
                    child: Text(
                      selectedFile == null
                          ? "Attach proof of registration"
                          : selectedFile!.name,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // SUBMIT BUTTON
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
                  onPressed: () async {
                    if (selectedFile == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please select a file")),
                      );
                      return;
                    }

                    // CREATE BUSINESS HOURS
                    Map<String, dynamic> businessHours = createBusinessHours();

                    print("Business Hours: $businessHours");

                    // CREATE MODEL
                    final user = RegisterModel(
                      fullName: "John Doe",
                      email: "john@mail.com",
                      phone: "+911234567890",
                      password: "12345678",
                      role: "farmer",
                      businessName: "Dairy Farm",
                      informalName: "London Dairy",
                      address: "Pune",
                      city: "Pune",
                      state: "Maharashtra",
                      zipCode: "411001",
                      registrationProof: selectedFile!.path ?? "",
                      businessHours: businessHours,
                      deviceToken: "123456",
                      type: "email",
                      socialId: "",
                    );

                    // API CALL
                    ApiService apiService = ApiService();

                    final response = await apiService.registerUser(
                      user.toJson(),
                    );

                    print("REGISTER RESPONSE: $response");

                    // HANDLE RESPONSE
                    if (response["success"] == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SignupSuccessScreen(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            response["message"] ?? "Register failed",
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    "Submit",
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
