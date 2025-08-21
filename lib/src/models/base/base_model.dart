abstract class BaseModel {
  final String? id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  
  BaseModel({
    this.id,
    this.createdAt,
    this.updatedAt,
  });
  
  Map<String, dynamic> toJson();
  
  // Helper method to parse dates safely
  static DateTime? parseDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) {
      try {
        return DateTime.parse(value);
      } catch (e) {
        return null;
      }
    }
    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }
    return null;
  }
  
  // Helper method to convert date to string
  static String? dateToString(DateTime? date) {
    return date?.toIso8601String();
  }
  
  // Helper method to parse bool safely
  static bool parseBool(dynamic value, {bool defaultValue = false}) {
    if (value == null) return defaultValue;
    if (value is bool) return value;
    if (value is String) {
      return value.toLowerCase() == 'true' || value == '1';
    }
    if (value is int) return value == 1;
    return defaultValue;
  }
  
  // Helper method to parse int safely
  static int? parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    if (value is double) return value.toInt();
    return null;
  }
  
  // Helper method to parse double safely
  static double? parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }
  
  // Helper method to parse string safely
  static String? parseString(dynamic value) {
    if (value == null) return null;
    return value.toString();
  }
  
  // Helper method to parse list safely
  static List<T> parseList<T>(
    dynamic value,
    T Function(dynamic) parser,
  ) {
    if (value == null) return [];
    if (value is! List) return [];
    return value.map((e) => parser(e)).toList();
  }
}

abstract class BaseResponse {
  final bool success;
  final String? message;
  final dynamic data;
  final Map<String, dynamic>? meta;
  
  BaseResponse({
    required this.success,
    this.message,
    this.data,
    this.meta,
  });
}

abstract class BasePaginatedResponse extends BaseResponse {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final int itemsPerPage;
  final bool hasNext;
  final bool hasPrevious;
  
  BasePaginatedResponse({
    required super.success,
    super.message,
    super.data,
    super.meta,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.itemsPerPage,
    required this.hasNext,
    required this.hasPrevious,
  });
}