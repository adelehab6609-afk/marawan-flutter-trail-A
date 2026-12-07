class ProfileModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String image;

  new({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.image,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json["id"],
      name: json["name"],
      email: json["email"],
      phone: json["phone"],
      image: json["image"],
    );
  }
}
