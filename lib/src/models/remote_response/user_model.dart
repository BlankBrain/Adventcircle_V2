import '../base/base_model.dart';
import '../../core/enums/user_role.dart';

class UserModel extends BaseModel {
  final String email;
  final String? firstName;
  final String? lastName;
  final String? username;
  final String? phoneNumber;
  final String? profileImage;
  final String? bio;
  final DateTime? dateOfBirth;
  final UserRole role;
  final bool isEmailVerified;
  final bool isPhoneVerified;
  final bool isActive;
  final String? churchId;
  final String? churchName;
  final Map<String, dynamic>? preferences;
  final Map<String, dynamic>? metadata;
  
  UserModel({
    super.id,
    super.createdAt,
    super.updatedAt,
    required this.email,
    this.firstName,
    this.lastName,
    this.username,
    this.phoneNumber,
    this.profileImage,
    this.bio,
    this.dateOfBirth,
    this.role = UserRole.member,
    this.isEmailVerified = false,
    this.isPhoneVerified = false,
    this.isActive = true,
    this.churchId,
    this.churchName,
    this.preferences,
    this.metadata,
  });
  
  String get fullName {
    if (firstName != null && lastName != null) {
      return '$firstName $lastName';
    } else if (firstName != null) {
      return firstName!;
    } else if (lastName != null) {
      return lastName!;
    } else {
      return username ?? email.split('@').first;
    }
  }
  
  String get displayName => username ?? fullName;
  
  String get initials {
    final name = fullName;
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    } else if (parts.isNotEmpty) {
      return parts.first.substring(0, 2).toUpperCase();
    }
    return 'U';
  }
  
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: BaseModel.parseString(json['id'] ?? json['_id']),
      createdAt: BaseModel.parseDateTime(json['createdAt'] ?? json['created_at']),
      updatedAt: BaseModel.parseDateTime(json['updatedAt'] ?? json['updated_at']),
      email: json['email'] ?? '',
      firstName: BaseModel.parseString(json['firstName'] ?? json['first_name']),
      lastName: BaseModel.parseString(json['lastName'] ?? json['last_name']),
      username: BaseModel.parseString(json['username']),
      phoneNumber: BaseModel.parseString(json['phoneNumber'] ?? json['phone_number']),
      profileImage: BaseModel.parseString(json['profileImage'] ?? json['profile_image']),
      bio: BaseModel.parseString(json['bio']),
      dateOfBirth: BaseModel.parseDateTime(json['dateOfBirth'] ?? json['date_of_birth']),
      role: UserRoleExtension.fromString(json['role'] ?? 'member'),
      isEmailVerified: BaseModel.parseBool(
        json['isEmailVerified'] ?? json['is_email_verified'] ?? json['email_verified'],
      ),
      isPhoneVerified: BaseModel.parseBool(
        json['isPhoneVerified'] ?? json['is_phone_verified'] ?? json['phone_verified'],
      ),
      isActive: BaseModel.parseBool(json['isActive'] ?? json['is_active'], defaultValue: true),
      churchId: BaseModel.parseString(json['churchId'] ?? json['church_id']),
      churchName: BaseModel.parseString(json['churchName'] ?? json['church_name']),
      preferences: json['preferences'] as Map<String, dynamic>?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }
  
  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'username': username,
      'phoneNumber': phoneNumber,
      'profileImage': profileImage,
      'bio': bio,
      'dateOfBirth': BaseModel.dateToString(dateOfBirth),
      'role': role.code,
      'isEmailVerified': isEmailVerified,
      'isPhoneVerified': isPhoneVerified,
      'isActive': isActive,
      'churchId': churchId,
      'churchName': churchName,
      'preferences': preferences,
      'metadata': metadata,
      'createdAt': BaseModel.dateToString(createdAt),
      'updatedAt': BaseModel.dateToString(updatedAt),
    };
  }
  
  UserModel copyWith({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? username,
    String? phoneNumber,
    String? profileImage,
    String? bio,
    DateTime? dateOfBirth,
    UserRole? role,
    bool? isEmailVerified,
    bool? isPhoneVerified,
    bool? isActive,
    String? churchId,
    String? churchName,
    Map<String, dynamic>? preferences,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      username: username ?? this.username,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImage: profileImage ?? this.profileImage,
      bio: bio ?? this.bio,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      role: role ?? this.role,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      isActive: isActive ?? this.isActive,
      churchId: churchId ?? this.churchId,
      churchName: churchName ?? this.churchName,
      preferences: preferences ?? this.preferences,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}