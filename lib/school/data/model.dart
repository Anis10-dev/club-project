class School {
  final String schoolId;
  final String name;
  final String? abbreviation;
  final String? profileImage;
  final String createdAt;
  final String updatedAt;
  final String institutionId;

  School({
    required this.schoolId,
    required this.name,
    required this.abbreviation,
    required this.profileImage,
    required this.createdAt,
    required this.updatedAt,
    required this.institutionId,
  });

  factory School.fromJson(Map json) {
    return School(
      schoolId: json['schoolId'],
      name: json['name'],
      abbreviation: json['abbreviation'],
      profileImage: json['profileImage'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      institutionId: json['institutionId'],
    );
  }
}





  // {
  //   "schoolId": "1c2c6da5-1c86-11f1-96f9-186024499097",
  //   "profileImage": null,
  //   "createdAt": "2026-03-10T16:36:14",
  //   "updatedAt": "0001-01-01T00:00:00",
  //   "institutionId": "0963289c-1c86-11f1-96f9-186024499097",
  //   "name": "School of Computing and Informatics",
  //   "abbreviation": "SCI"
  // }