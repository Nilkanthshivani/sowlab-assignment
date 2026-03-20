class RegisterModel {
  String fullName;
  String email;
  String phone;
  String password;
  String role;
  String businessName;
  String informalName;
  String address;
  String city;
  String state;
  String zipCode;
  String registrationProof;
  Map<String, dynamic> businessHours;
  String deviceToken;
  String type;
  String socialId;

  RegisterModel({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
    required this.businessName,
    required this.informalName,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.registrationProof,
    required this.businessHours,
    required this.deviceToken,
    required this.type,
    required this.socialId,
  });

  Map<String, dynamic> toJson() {
    return {
      "full_name": fullName.trim(),
      "email": email.trim(),
      "phone": phone.trim(),
      "password": password,
      "role": role,
      "business_name": businessName.trim(),
      "informal_name": informalName.trim(),
      "address": address.trim(),
      "city": city.trim(),
      "state": state.trim(),
      "zip_code": int.tryParse(zipCode) ?? 0,
      "registration_proof": registrationProof,
      "business_hours": businessHours,
      "device_token": deviceToken,
      "type": type,
      "social_id": socialId,
    };
  }
}
