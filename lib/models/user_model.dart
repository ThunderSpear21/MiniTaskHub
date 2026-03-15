import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String id;
  final String? email;
  final String? username;

  const UserModel({required this.id, this.email, this.username});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String?,
      username:
          json['user_metadata']?['username'] as String? ??
          json['username'] as String?,
    );
  }

  @override
  List<Object?> get props => [id, email, username];
}
