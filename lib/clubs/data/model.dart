class Club {
  final String clubId;
  final String createdAt;
  final String updatedAt;
  final String? profileImage;
  final String? schoolId;
  final String name;
  final String? abbreviation;
  final String userId;

  Club({
    required this.clubId,
    required this.createdAt,
    required this.updatedAt,
    required this.profileImage,
    required this.schoolId,
    required this.name,
    required this.abbreviation,
    required this.userId,
  });

  factory Club.fromJson(Map json) {
    return Club(
      clubId: json['clubId'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      profileImage: json['profileImage'],
      schoolId: json['schoolId'],
      name: json['name'],
      abbreviation: json['abbreviation'],
      userId: json['userId'],
    );
  }
}










// [
//   {
//     "clubId": "string",
//     "createdAt": "2026-04-29T04:10:33.683Z",
//     "updatedAt": "2026-04-29T04:10:33.683Z",
//     "profileImage": null,
//     "schoolId": null,
//     "name": "string",
//     "abbreviation": null,
//     "userId": "string"
//   }
// ]