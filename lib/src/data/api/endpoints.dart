class Endpoints {
  Endpoints._();
  
  // Base URL is configured in AppConfig
  
  // Authentication
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String changePassword = '/auth/change-password';
  static const String verifyEmail = '/auth/verify-email';
  static const String resendVerification = '/auth/resend-verification';
  
  // User
  static const String profile = '/user/profile';
  static const String updateProfile = '/user/profile';
  static const String uploadAvatar = '/user/avatar';
  static const String users = '/users';
  static String userById(String id) => '/users/$id';
  
  // Posts
  static const String posts = '/posts';
  static String postById(String id) => '/posts/$id';
  static String likePost(String id) => '/posts/$id/like';
  static String unlikePost(String id) => '/posts/$id/unlike';
  static String bookmarkPost(String id) => '/posts/$id/bookmark';
  static String sharePost(String id) => '/posts/$id/share';
  
  // Comments
  static String postComments(String postId) => '/posts/$postId/comments';
  static String commentById(String postId, String commentId) => '/posts/$postId/comments/$commentId';
  static String likeComment(String commentId) => '/comments/$commentId/like';
  
  // Events
  static const String events = '/events';
  static String eventById(String id) => '/events/$id';
  static String rsvpEvent(String id) => '/events/$id/rsvp';
  static String eventAttendees(String id) => '/events/$id/attendees';
  static const String myEvents = '/events/my';
  static const String upcomingEvents = '/events/upcoming';
  static const String pastEvents = '/events/past';
  
  // Donations
  static const String donations = '/donations';
  static const String donationCampaigns = '/donations/campaigns';
  static String campaignById(String id) => '/donations/campaigns/$id';
  static const String makeDonation = '/donations/donate';
  static const String donationHistory = '/donations/history';
  static const String donationStats = '/donations/stats';
  
  // Churches
  static const String churches = '/churches';
  static String churchById(String id) => '/churches/$id';
  static String joinChurch(String id) => '/churches/$id/join';
  static String leaveChurch(String id) => '/churches/$id/leave';
  static String churchMembers(String id) => '/churches/$id/members';
  
  // Notifications
  static const String notifications = '/notifications';
  static String markNotificationRead(String id) => '/notifications/$id/read';
  static const String markAllNotificationsRead = '/notifications/read-all';
  static const String notificationSettings = '/notifications/settings';
  
  // Search
  static const String search = '/search';
  static const String searchUsers = '/search/users';
  static const String searchPosts = '/search/posts';
  static const String searchEvents = '/search/events';
  
  // Upload
  static const String uploadImage = '/upload/image';
  static const String uploadVideo = '/upload/video';
  static const String uploadFile = '/upload/file';
  
  // Settings
  static const String settings = '/settings';
  static const String updateSettings = '/settings';
  static const String privacySettings = '/settings/privacy';
  static const String notificationPreferences = '/settings/notifications';
}