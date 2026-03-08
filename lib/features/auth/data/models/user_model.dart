import 'package:ecommerce_app/features/auth/domain/entities/user.dart';

/// User model - Data layer
/// Extends the domain entity and adds serialization logic
class UserModel extends User {
  
  /// Create UserModel from User entity
  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      email: user.email,
      fullName: user.fullName,
      role: user.role,
      avatarUrl: user.avatarUrl,
      createdAt: user.createdAt,
    );
  }
  const UserModel({
    required super.id,
    required super.email,
    required super.role, required super.createdAt, super.fullName,
    super.avatarUrl,
  });
  
  /// Create UserModel from JSON (from Supabase)
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['full_name'] as String?,
      role: json['role'] as String? ?? 'customer',
      avatarUrl: json['avatar_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
  
  /// Convert UserModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
      'role': role,
      'avatar_url': avatarUrl,
      'created_at': createdAt.toIso8601String(),
    };
  }
  
  /// Convert to User entity
  User toEntity() {
    return User(
      id: id,
      email: email,
      fullName: fullName,
      role: role,
      avatarUrl: avatarUrl,
      createdAt: createdAt,
    );
  }
  
  /// Create a copy with modified fields
  UserModel copyWith({
    String? id,
    String? email,
    String? fullName,
    String? role,
    String? avatarUrl,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}