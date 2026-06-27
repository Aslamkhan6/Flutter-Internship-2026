class UserModel {
  final String name;
  final String role;
  final String email;
  final String phone;
  final String location;
  final String about;
  final List<String> skills;

  UserModel({
    required this.name,
    required this.role,
    required this.email,
    required this.phone,
    required this.location,
    required this.about,
    required this.skills,
  });
}