// ─── STEP 1 : MODEL ──────────────────────────────────────────────────────────
// Maps the JSON from GET https://dummyjson.com/users
// Real fields: firstName, lastName, email, phone, image, company, city.

class UserModel {
  final int id;
  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final String phone;
  final String imageUrl;   // real avatar URL from dummyjson
  final String company;    // company.name
  final String jobTitle;   // company.title
  final String city;       // address.city

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.phone,
    required this.imageUrl,
    required this.company,
    required this.jobTitle,
    required this.city,
  });

  /// Full display name.
  String get name => '$firstName $lastName';

  /// First letter of firstName — fallback for the avatar.
  String get initial => firstName.isNotEmpty ? firstName[0].toUpperCase() : '?';

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final companyMap = json['company'] as Map<String, dynamic>;
    final addressMap = json['address'] as Map<String, dynamic>;
    return UserModel(
      id:        json['id'] as int,
      firstName: json['firstName'] as String,
      lastName:  json['lastName'] as String,
      username:  json['username'] as String,
      email:     json['email'] as String,
      phone:     json['phone'] as String,
      imageUrl:  json['image'] as String,
      company:   companyMap['name'] as String,
      jobTitle:  companyMap['title'] as String,
      city:      addressMap['city'] as String,
    );
  }
}
