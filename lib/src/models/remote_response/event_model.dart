import '../base/base_model.dart';
import 'user_model.dart';

class EventModel extends BaseModel {
  final String title;
  final String description;
  final DateTime startDate;
  final DateTime endDate;
  final String? location;
  final String? address;
  final double? latitude;
  final double? longitude;
  final String? imageUrl;
  final List<String>? images;
  final String? organizerId;
  final UserModel? organizer;
  final String? churchId;
  final String? churchName;
  final EventType type;
  final EventStatus status;
  final int capacity;
  final int attendeesCount;
  final bool isRegistrationRequired;
  final bool isPublic;
  final double? price;
  final String? currency;
  final List<String>? tags;
  final Map<String, dynamic>? metadata;
  final RSVPStatus? userRsvpStatus;
  final List<AttendeeModel>? attendees;
  
  EventModel({
    super.id,
    super.createdAt,
    super.updatedAt,
    required this.title,
    required this.description,
    required this.startDate,
    required this.endDate,
    this.location,
    this.address,
    this.latitude,
    this.longitude,
    this.imageUrl,
    this.images,
    this.organizerId,
    this.organizer,
    this.churchId,
    this.churchName,
    this.type = EventType.general,
    this.status = EventStatus.upcoming,
    this.capacity = 0,
    this.attendeesCount = 0,
    this.isRegistrationRequired = false,
    this.isPublic = true,
    this.price,
    this.currency = 'USD',
    this.tags,
    this.metadata,
    this.userRsvpStatus,
    this.attendees,
  });
  
  bool get isFree => price == null || price == 0;
  bool get isFull => capacity > 0 && attendeesCount >= capacity;
  bool get isOngoing {
    final now = DateTime.now();
    return now.isAfter(startDate) && now.isBefore(endDate);
  }
  bool get isPast => DateTime.now().isAfter(endDate);
  bool get isUpcoming => DateTime.now().isBefore(startDate);
  
  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: BaseModel.parseString(json['id'] ?? json['_id']),
      createdAt: BaseModel.parseDateTime(json['createdAt'] ?? json['created_at']),
      updatedAt: BaseModel.parseDateTime(json['updatedAt'] ?? json['updated_at']),
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      startDate: BaseModel.parseDateTime(json['startDate'] ?? json['start_date']) ?? DateTime.now(),
      endDate: BaseModel.parseDateTime(json['endDate'] ?? json['end_date']) ?? DateTime.now(),
      location: BaseModel.parseString(json['location']),
      address: BaseModel.parseString(json['address']),
      latitude: BaseModel.parseDouble(json['latitude'] ?? json['lat']),
      longitude: BaseModel.parseDouble(json['longitude'] ?? json['lng'] ?? json['lon']),
      imageUrl: BaseModel.parseString(json['imageUrl'] ?? json['image_url']),
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      organizerId: BaseModel.parseString(json['organizerId'] ?? json['organizer_id']),
      organizer: json['organizer'] != null ? UserModel.fromJson(json['organizer']) : null,
      churchId: BaseModel.parseString(json['churchId'] ?? json['church_id']),
      churchName: BaseModel.parseString(json['churchName'] ?? json['church_name']),
      type: EventType.fromString(json['type'] ?? 'general'),
      status: EventStatus.fromString(json['status'] ?? 'upcoming'),
      capacity: BaseModel.parseInt(json['capacity']) ?? 0,
      attendeesCount: BaseModel.parseInt(json['attendeesCount'] ?? json['attendees_count']) ?? 0,
      isRegistrationRequired: BaseModel.parseBool(
        json['isRegistrationRequired'] ?? json['is_registration_required'] ?? json['registration_required'],
      ),
      isPublic: BaseModel.parseBool(json['isPublic'] ?? json['is_public'], defaultValue: true),
      price: BaseModel.parseDouble(json['price']),
      currency: BaseModel.parseString(json['currency']) ?? 'USD',
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
      metadata: json['metadata'] as Map<String, dynamic>?,
      userRsvpStatus: json['userRsvpStatus'] != null || json['user_rsvp_status'] != null
          ? RSVPStatus.fromString(json['userRsvpStatus'] ?? json['user_rsvp_status'])
          : null,
      attendees: json['attendees'] != null 
          ? (json['attendees'] as List).map((e) => AttendeeModel.fromJson(e)).toList()
          : null,
    );
  }
  
  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'startDate': BaseModel.dateToString(startDate),
      'endDate': BaseModel.dateToString(endDate),
      'location': location,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'imageUrl': imageUrl,
      'images': images,
      'organizerId': organizerId,
      'organizer': organizer?.toJson(),
      'churchId': churchId,
      'churchName': churchName,
      'type': type.name,
      'status': status.name,
      'capacity': capacity,
      'attendeesCount': attendeesCount,
      'isRegistrationRequired': isRegistrationRequired,
      'isPublic': isPublic,
      'price': price,
      'currency': currency,
      'tags': tags,
      'metadata': metadata,
      'userRsvpStatus': userRsvpStatus?.name,
      'attendees': attendees?.map((e) => e.toJson()).toList(),
      'createdAt': BaseModel.dateToString(createdAt),
      'updatedAt': BaseModel.dateToString(updatedAt),
    };
  }
}

enum EventType {
  general,
  worship,
  prayer,
  study,
  youth,
  kids,
  social,
  conference,
  retreat,
  fundraiser,
}

extension EventTypeExtension on EventType {
  String get name {
    switch (this) {
      case EventType.general:
        return 'General';
      case EventType.worship:
        return 'Worship Service';
      case EventType.prayer:
        return 'Prayer Meeting';
      case EventType.study:
        return 'Bible Study';
      case EventType.youth:
        return 'Youth Event';
      case EventType.kids:
        return 'Kids Event';
      case EventType.social:
        return 'Social Gathering';
      case EventType.conference:
        return 'Conference';
      case EventType.retreat:
        return 'Retreat';
      case EventType.fundraiser:
        return 'Fundraiser';
    }
  }
  
  static EventType fromString(String type) {
    switch (type.toLowerCase()) {
      case 'worship':
        return EventType.worship;
      case 'prayer':
        return EventType.prayer;
      case 'study':
        return EventType.study;
      case 'youth':
        return EventType.youth;
      case 'kids':
        return EventType.kids;
      case 'social':
        return EventType.social;
      case 'conference':
        return EventType.conference;
      case 'retreat':
        return EventType.retreat;
      case 'fundraiser':
        return EventType.fundraiser;
      default:
        return EventType.general;
    }
  }
}

enum EventStatus {
  draft,
  upcoming,
  ongoing,
  completed,
  cancelled,
}

extension EventStatusExtension on EventStatus {
  String get name {
    switch (this) {
      case EventStatus.draft:
        return 'Draft';
      case EventStatus.upcoming:
        return 'Upcoming';
      case EventStatus.ongoing:
        return 'Ongoing';
      case EventStatus.completed:
        return 'Completed';
      case EventStatus.cancelled:
        return 'Cancelled';
    }
  }
  
  static EventStatus fromString(String status) {
    switch (status.toLowerCase()) {
      case 'draft':
        return EventStatus.draft;
      case 'upcoming':
        return EventStatus.upcoming;
      case 'ongoing':
        return EventStatus.ongoing;
      case 'completed':
        return EventStatus.completed;
      case 'cancelled':
        return EventStatus.cancelled;
      default:
        return EventStatus.upcoming;
    }
  }
}

enum RSVPStatus {
  going,
  interested,
  notGoing,
}

extension RSVPStatusExtension on RSVPStatus {
  String get name {
    switch (this) {
      case RSVPStatus.going:
        return 'Going';
      case RSVPStatus.interested:
        return 'Interested';
      case RSVPStatus.notGoing:
        return 'Not Going';
    }
  }
  
  static RSVPStatus fromString(String status) {
    switch (status.toLowerCase()) {
      case 'going':
        return RSVPStatus.going;
      case 'interested':
        return RSVPStatus.interested;
      case 'notgoing':
      case 'not_going':
        return RSVPStatus.notGoing;
      default:
        return RSVPStatus.interested;
    }
  }
}

class AttendeeModel {
  final String? userId;
  final UserModel? user;
  final RSVPStatus status;
  final DateTime? respondedAt;
  
  AttendeeModel({
    this.userId,
    this.user,
    required this.status,
    this.respondedAt,
  });
  
  factory AttendeeModel.fromJson(Map<String, dynamic> json) {
    return AttendeeModel(
      userId: BaseModel.parseString(json['userId'] ?? json['user_id']),
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      status: RSVPStatus.fromString(json['status'] ?? 'interested'),
      respondedAt: BaseModel.parseDateTime(json['respondedAt'] ?? json['responded_at']),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'user': user?.toJson(),
      'status': status.name,
      'respondedAt': BaseModel.dateToString(respondedAt),
    };
  }
}