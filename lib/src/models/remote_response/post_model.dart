import '../base/base_model.dart';
import '../../core/enums/post_type.dart';
import 'user_model.dart';

class PostModel extends BaseModel {
  final String content;
  final PostType type;
  final String? userId;
  final UserModel? user;
  final List<String> images;
  final String? videoUrl;
  final int likesCount;
  final int commentsCount;
  final int sharesCount;
  final bool isLiked;
  final bool isBookmarked;
  final bool isPinned;
  final bool isPublished;
  final List<String>? tags;
  final Map<String, dynamic>? metadata;
  final String? churchId;
  final List<CommentModel>? comments;
  
  PostModel({
    super.id,
    super.createdAt,
    super.updatedAt,
    required this.content,
    required this.type,
    this.userId,
    this.user,
    this.images = const [],
    this.videoUrl,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.sharesCount = 0,
    this.isLiked = false,
    this.isBookmarked = false,
    this.isPinned = false,
    this.isPublished = true,
    this.tags,
    this.metadata,
    this.churchId,
    this.comments,
  });
  
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: BaseModel.parseString(json['id'] ?? json['_id']),
      createdAt: BaseModel.parseDateTime(json['createdAt'] ?? json['created_at']),
      updatedAt: BaseModel.parseDateTime(json['updatedAt'] ?? json['updated_at']),
      content: json['content'] ?? '',
      type: PostTypeExtension.fromString(json['type'] ?? 'text'),
      userId: BaseModel.parseString(json['userId'] ?? json['user_id']),
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      images: List<String>.from(json['images'] ?? []),
      videoUrl: BaseModel.parseString(json['videoUrl'] ?? json['video_url']),
      likesCount: BaseModel.parseInt(json['likesCount'] ?? json['likes_count']) ?? 0,
      commentsCount: BaseModel.parseInt(json['commentsCount'] ?? json['comments_count']) ?? 0,
      sharesCount: BaseModel.parseInt(json['sharesCount'] ?? json['shares_count']) ?? 0,
      isLiked: BaseModel.parseBool(json['isLiked'] ?? json['is_liked']),
      isBookmarked: BaseModel.parseBool(json['isBookmarked'] ?? json['is_bookmarked']),
      isPinned: BaseModel.parseBool(json['isPinned'] ?? json['is_pinned']),
      isPublished: BaseModel.parseBool(json['isPublished'] ?? json['is_published'], defaultValue: true),
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
      metadata: json['metadata'] as Map<String, dynamic>?,
      churchId: BaseModel.parseString(json['churchId'] ?? json['church_id']),
      comments: json['comments'] != null 
          ? (json['comments'] as List).map((e) => CommentModel.fromJson(e)).toList()
          : null,
    );
  }
  
  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'content': content,
      'type': type.name,
      'userId': userId,
      'user': user?.toJson(),
      'images': images,
      'videoUrl': videoUrl,
      'likesCount': likesCount,
      'commentsCount': commentsCount,
      'sharesCount': sharesCount,
      'isLiked': isLiked,
      'isBookmarked': isBookmarked,
      'isPinned': isPinned,
      'isPublished': isPublished,
      'tags': tags,
      'metadata': metadata,
      'churchId': churchId,
      'comments': comments?.map((e) => e.toJson()).toList(),
      'createdAt': BaseModel.dateToString(createdAt),
      'updatedAt': BaseModel.dateToString(updatedAt),
    };
  }
  
  PostModel copyWith({
    String? id,
    String? content,
    PostType? type,
    String? userId,
    UserModel? user,
    List<String>? images,
    String? videoUrl,
    int? likesCount,
    int? commentsCount,
    int? sharesCount,
    bool? isLiked,
    bool? isBookmarked,
    bool? isPinned,
    bool? isPublished,
    List<String>? tags,
    Map<String, dynamic>? metadata,
    String? churchId,
    List<CommentModel>? comments,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PostModel(
      id: id ?? this.id,
      content: content ?? this.content,
      type: type ?? this.type,
      userId: userId ?? this.userId,
      user: user ?? this.user,
      images: images ?? this.images,
      videoUrl: videoUrl ?? this.videoUrl,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      sharesCount: sharesCount ?? this.sharesCount,
      isLiked: isLiked ?? this.isLiked,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isPinned: isPinned ?? this.isPinned,
      isPublished: isPublished ?? this.isPublished,
      tags: tags ?? this.tags,
      metadata: metadata ?? this.metadata,
      churchId: churchId ?? this.churchId,
      comments: comments ?? this.comments,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CommentModel extends BaseModel {
  final String content;
  final String? userId;
  final UserModel? user;
  final String? postId;
  final String? parentId;
  final int likesCount;
  final bool isLiked;
  final List<CommentModel>? replies;
  
  CommentModel({
    super.id,
    super.createdAt,
    super.updatedAt,
    required this.content,
    this.userId,
    this.user,
    this.postId,
    this.parentId,
    this.likesCount = 0,
    this.isLiked = false,
    this.replies,
  });
  
  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: BaseModel.parseString(json['id'] ?? json['_id']),
      createdAt: BaseModel.parseDateTime(json['createdAt'] ?? json['created_at']),
      updatedAt: BaseModel.parseDateTime(json['updatedAt'] ?? json['updated_at']),
      content: json['content'] ?? '',
      userId: BaseModel.parseString(json['userId'] ?? json['user_id']),
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      postId: BaseModel.parseString(json['postId'] ?? json['post_id']),
      parentId: BaseModel.parseString(json['parentId'] ?? json['parent_id']),
      likesCount: BaseModel.parseInt(json['likesCount'] ?? json['likes_count']) ?? 0,
      isLiked: BaseModel.parseBool(json['isLiked'] ?? json['is_liked']),
      replies: json['replies'] != null 
          ? (json['replies'] as List).map((e) => CommentModel.fromJson(e)).toList()
          : null,
    );
  }
  
  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'content': content,
      'userId': userId,
      'user': user?.toJson(),
      'postId': postId,
      'parentId': parentId,
      'likesCount': likesCount,
      'isLiked': isLiked,
      'replies': replies?.map((e) => e.toJson()).toList(),
      'createdAt': BaseModel.dateToString(createdAt),
      'updatedAt': BaseModel.dateToString(updatedAt),
    };
  }
}