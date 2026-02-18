import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String role;
  final String username;
  final List<String> userCart;
  final List<String> userWish;
  final List<String> userRecentlyViewed;
  final String userImage;
  final Timestamp createdAt;

  UserModel({
    required this.uid,
    required this.email,
    required this.role,
    required this.username,
    required this.userCart,
    required this.userWish,
    required this.userRecentlyViewed,
    required this.userImage,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'role': role,
      'username': username,
      'userCart': userCart,
      'userWish': userWish,
      'userRecentlyViewed': userRecentlyViewed,
      'userImage': userImage,
      'createdAt': createdAt,
    };
  }

  factory UserModel.fromMap(String uid, Map<String, dynamic> data) {
    return UserModel(
      uid: uid,
      email: data['email'] ?? '',
      role: data['role'] ?? 'user',
      username: data['username'] ?? '',
      userCart: List<String>.from(data['userCart'] ?? []),
      userWish: List<String>.from(data['userWish'] ?? []),
      userRecentlyViewed: List<String>.from(data['userRecentlyViewed'] ?? []),
      userImage: data['userImage'] ?? '',
      createdAt: data['createdAt'] ?? Timestamp.now(),
    );
  }

  UserModel copyWith({
    String? uid,
    String? email,
    String? role,
    String? username,
    List<String>? userCart,
    List<String>? userWish,
    List<String>? userRecentlyViewed,
    String? userImage,
    Timestamp? createdAt,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      role: role ?? this.role,
      username: username ?? this.username,
      userCart: userCart ?? this.userCart,
      userWish: userWish ?? this.userWish,
      userRecentlyViewed: userRecentlyViewed ?? this.userRecentlyViewed,
      userImage: userImage ?? this.userImage,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory UserModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel.fromMap(doc.id, data);
  }
}
