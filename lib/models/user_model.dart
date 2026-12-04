import 'package:civic_indian/models/enums.dart';
import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String uid, name, email, cityId;
  final UserRole role;
  final String? photoUrl;
  final DateTime? createdAt;

  const UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.cityId,
    required this.role,
    required this.photoUrl,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [uid, name, email, cityId, role, photoUrl];
}
