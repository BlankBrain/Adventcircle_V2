enum UserRole {
  guest,
  member,
  volunteer,
  leader,
  pastor,
  admin,
}

extension UserRoleExtension on UserRole {
  String get name {
    switch (this) {
      case UserRole.guest:
        return 'Guest';
      case UserRole.member:
        return 'Member';
      case UserRole.volunteer:
        return 'Volunteer';
      case UserRole.leader:
        return 'Leader';
      case UserRole.pastor:
        return 'Pastor';
      case UserRole.admin:
        return 'Admin';
    }
  }
  
  String get code {
    switch (this) {
      case UserRole.guest:
        return 'guest';
      case UserRole.member:
        return 'member';
      case UserRole.volunteer:
        return 'volunteer';
      case UserRole.leader:
        return 'leader';
      case UserRole.pastor:
        return 'pastor';
      case UserRole.admin:
        return 'admin';
    }
  }
  
  bool get canCreatePosts => this != UserRole.guest;
  bool get canCreateEvents => index >= UserRole.volunteer.index;
  bool get canManageDonations => index >= UserRole.leader.index;
  bool get canManageUsers => index >= UserRole.admin.index;
  
  static UserRole fromString(String role) {
    switch (role.toLowerCase()) {
      case 'guest':
        return UserRole.guest;
      case 'member':
        return UserRole.member;
      case 'volunteer':
        return UserRole.volunteer;
      case 'leader':
        return UserRole.leader;
      case 'pastor':
        return UserRole.pastor;
      case 'admin':
        return UserRole.admin;
      default:
        return UserRole.guest;
    }
  }
}