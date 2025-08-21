class AppRoutes {
  AppRoutes._();
  
  // Initial
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  
  // Auth
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String verifyEmail = '/verify-email';
  
  // Main Navigation
  static const String main = '/main';
  static const String home = '/home';
  static const String community = '/community';
  static const String events = '/events';
  static const String donations = '/donations';
  static const String products = '/products';
  
  // Community
  static const String createPost = '/create-post';
  static const String postDetail = '/post-detail';
  static const String editPost = '/edit-post';
  
  // Events
  static const String eventDetail = '/event-detail';
  static const String createEvent = '/create-event';
  static const String editEvent = '/edit-event';
  static const String eventRsvp = '/event-rsvp';
  static const String myEvents = '/my-events';
  
  // Donations
  static const String donationCampaigns = '/donation-campaigns';
  static const String campaignDetail = '/campaign-detail';
  static const String makeDonation = '/make-donation';
  static const String donationHistory = '/donation-history';
  static const String donationSuccess = '/donation-success';
  
  // Products
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orderSuccess = '/order-success';
  static const String orderHistory = '/order-history';
  
  // Profile
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String accountSettings = '/account-settings';
  static const String privacySettings = '/privacy-settings';
  static const String notificationSettings = '/notification-settings';
  static const String changePassword = '/change-password';
  static const String about = '/about';
  static const String help = '/help';
  static const String termsOfService = '/terms-of-service';
  static const String privacyPolicy = '/privacy-policy';
  
  // Church & Hierarchy
  static const String churches = '/churches';
  static const String churchDetail = '/church-detail';
  static const String joinChurch = '/join-church';
  static const String myChurch = '/my-church';
  static const String churchFinder = '/church-finder';
  static const String churchCheckin = '/church-checkin';
  static const String hierarchyDashboard = '/hierarchy-dashboard';
  static const String conferenceView = '/conference';
  static const String unionView = '/union';
  static const String divisionView = '/division';
  
  // Search
  static const String search = '/search';
  static const String searchResults = '/search-results';
  
  // Notifications
  static const String notifications = '/notifications';
  
  // Marketplace
  static const String marketplace = '/marketplace';
  static const String vendorProfile = '/vendor-profile';
  static const String serviceListing = '/service-listing';
  static const String createListing = '/create-listing';
  static const String vendorDashboard = '/vendor-dashboard';
  
  // Spiritual Resources
  static const String spiritualResources = '/spiritual-resources';
  static const String bibleReader = '/bible-reader';
  static const String sabbathSchool = '/sabbath-school';
  static const String hymnal = '/hymnal';
  static const String egwLibrary = '/egw-library';
  static const String fundamentalBeliefs = '/fundamental-beliefs';
  
  // Messaging
  static const String messaging = '/messaging';
  static const String chatRoom = '/chat-room';
  static const String groupChat = '/group-chat';
  static const String broadcast = '/broadcast';
  
  // Tithe & Donations
  static const String titheOffering = '/tithe-offering';
  static const String recurringDonations = '/recurring-donations';
  static const String donationReceipt = '/donation-receipt';
  static const String projectFunding = '/project-funding';
  
  // Social Feed
  static const String socialFeed = '/social-feed';
  static const String churchSocialPage = '/church-social-page';
  
  // News & Banners
  static const String newsHub = '/news-hub';
  static const String adventistWorld = '/adventist-world';
  static const String announcements = '/announcements';
  
  // Error Pages
  static const String notFound = '/404';
  static const String serverError = '/500';
  static const String maintenance = '/maintenance';
}