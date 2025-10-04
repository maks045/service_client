import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String name;
  final String id;
  final String login;
  final String email;

  const UserModel({
    required this.name,
    required this.id,
    required this.login,
    required this.email,
  });

  @override
  List<Object?> get props => [name];
}
