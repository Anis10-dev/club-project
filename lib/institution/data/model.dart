class Institution {
  final String institutionId;
  final String? profileImage;
  final String createdAt;
  final String upDatedAt;
  final String email;
  final String name;
  final String? abbreviation;

  Institution({
    required this.institutionId,
    required this.profileImage,
    required this.createdAt,
    required this.upDatedAt,
    required this.email,
    required this.name,
    required this.abbreviation,
  });
  factory Institution.fromJson(Map json) => Institution(
    institutionId: json['institutionId'],
    profileImage: json['profileImage'],
    createdAt: json['createdAt'],
    upDatedAt: json['upDatedAt'],
    email: json['email'],
    name: json['name'],
    abbreviation: json['abbreviation'],
  );
}
