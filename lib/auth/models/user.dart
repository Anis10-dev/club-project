class User {
final String userId;
final String firstName;
final String lastName;
final String email;
final String? profileImage;
final String refreshToken;
final String accessToken;

User({
  required this.userId,
  required this.firstName,
  required this.lastName,
  required this.email,
   this.profileImage,
  required this.refreshToken,
  required this.accessToken
});
factory User.fromJson(Map json) {
  return User(
    userId: json['userId'],
    firstName: json['firstName'],
    lastName: json['lastName'],
    email: json['email'],
    profileImage: json['profileImage'],
    refreshToken: json['token']['refreshToken'],
    accessToken: json['token']['accessToken']
  );
}
}
 User? user;