
enum AuthRole {
  student,
  school,
}

class AuthModel {
  final String uid;
  final String name;
  final String email;
  final String? photoUrl;
  final String? idToken;
  final AuthRole role;

  const AuthModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
    this.photoUrl,
    this.idToken,
  });

  factory AuthModel.fromFirebase({
    required String uid,
    required String name,
    required String email,
    required AuthRole role,
    String? photoUrl,
    String? idToken,
  }) {
    return AuthModel(
      uid: uid,
      name: name,
      email: email,
      photoUrl: photoUrl,
      idToken: idToken,
      role: role,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'photo_url': photoUrl,
      'role': role.name,
    };
  }
}
