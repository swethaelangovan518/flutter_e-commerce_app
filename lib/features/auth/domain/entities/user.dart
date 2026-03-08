import 'package:equatable/equatable.dart';

/// User entity - Domain layer
/// This represents the core business model, independent of any data source
class User extends Equatable {
  
  const User({
    required this.id,
    required this.email,
    required this.role, required this.createdAt, this.fullName,
    this.avatarUrl,
  });
  final String id;
  final String email;
  final String? fullName;
  final String role;
  final String? avatarUrl;
  final DateTime createdAt;
  
  /// Check if user is admin
  bool get isAdmin => role == 'admin';
  
  /// Check if user is customer
  bool get isCustomer => role == 'customer';
  
  @override
  List<Object?> get props => [
    id,
    email,
    fullName,
    role,
    avatarUrl,
    createdAt,
  ];
  
  @override
  String toString() {
    return 'User(id: $id, email: $email, role: $role)';
  }
}