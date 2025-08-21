/// SDA Church Hierarchy Levels
/// Represents the organizational structure of the Seventh-day Adventist Church
enum HierarchyLevel {
  generalConference, // Top-level admin
  division,          // Geographic/administrative regions
  union,             // Groups of conferences
  conference,        // Groups of churches
  localChurch,       // Individual church
  member,            // Individual member
}

extension HierarchyLevelExtension on HierarchyLevel {
  String get name {
    switch (this) {
      case HierarchyLevel.generalConference:
        return 'General Conference';
      case HierarchyLevel.division:
        return 'Division';
      case HierarchyLevel.union:
        return 'Union';
      case HierarchyLevel.conference:
        return 'Conference';
      case HierarchyLevel.localChurch:
        return 'Local Church';
      case HierarchyLevel.member:
        return 'Member';
    }
  }
  
  String get code {
    switch (this) {
      case HierarchyLevel.generalConference:
        return 'gc';
      case HierarchyLevel.division:
        return 'div';
      case HierarchyLevel.union:
        return 'union';
      case HierarchyLevel.conference:
        return 'conf';
      case HierarchyLevel.localChurch:
        return 'church';
      case HierarchyLevel.member:
        return 'member';
    }
  }
  
  int get level => index;
  
  bool get isAdministrative => index < HierarchyLevel.member.index;
  
  bool get canManageSubEntities => index < HierarchyLevel.localChurch.index;
  
  bool get canBroadcast => index <= HierarchyLevel.localChurch.index;
  
  static HierarchyLevel fromString(String level) {
    switch (level.toLowerCase()) {
      case 'gc':
      case 'general_conference':
      case 'generalconference':
        return HierarchyLevel.generalConference;
      case 'div':
      case 'division':
        return HierarchyLevel.division;
      case 'union':
        return HierarchyLevel.union;
      case 'conf':
      case 'conference':
        return HierarchyLevel.conference;
      case 'church':
      case 'local_church':
      case 'localchurch':
        return HierarchyLevel.localChurch;
      case 'member':
      default:
        return HierarchyLevel.member;
    }
  }
}