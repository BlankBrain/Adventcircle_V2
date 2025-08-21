import 'package:get/get.dart';
import 'app_routes.dart';

// Import bindings (to be created)
import '../modules/auth/bindings/auth_binding.dart';
import '../modules/community/bindings/community_binding.dart';
import '../modules/events/bindings/events_binding.dart';
import '../modules/donations/bindings/donations_binding.dart';
import '../modules/products/bindings/products_binding.dart';
import '../modules/profile/bindings/profile_binding.dart';

// Import views (to be created)
import '../modules/auth/views/splash_view.dart';
import '../modules/auth/views/login_view.dart';
import '../modules/auth/views/register_view.dart';
import '../modules/auth/views/forgot_password_view.dart';

import '../modules/community/views/feed_view.dart';
import '../modules/community/views/create_post_view.dart';
import '../modules/community/views/post_detail_view.dart';

import '../modules/events/views/events_list_view.dart';
import '../modules/events/views/event_detail_view.dart';
import '../modules/events/views/create_event_view.dart';

import '../modules/donations/views/donations_view.dart';
import '../modules/donations/views/campaign_detail_view.dart';
import '../modules/donations/views/donation_form_view.dart';

import '../modules/products/views/products_list_view.dart';
import '../modules/products/views/product_detail_view.dart';
import '../modules/products/views/cart_view.dart';

import '../modules/profile/views/profile_view.dart';
import '../modules/profile/views/edit_profile_view.dart';
import '../modules/profile/views/settings_view.dart';

class AppPages {
  AppPages._();
  
  static const initial = AppRoutes.splash;
  
  static final routes = [
    // Auth Routes
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: AuthBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: AuthBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordView(),
      binding: AuthBinding(),
      transition: Transition.rightToLeft,
    ),
    
    // Community Routes
    GetPage(
      name: AppRoutes.community,
      page: () => const FeedView(),
      binding: CommunityBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.createPost,
      page: () => const CreatePostView(),
      binding: CommunityBinding(),
      transition: Transition.downToUp,
    ),
    GetPage(
      name: AppRoutes.postDetail,
      page: () => const PostDetailView(),
      binding: CommunityBinding(),
      transition: Transition.rightToLeft,
    ),
    
    // Events Routes
    GetPage(
      name: AppRoutes.events,
      page: () => const EventsListView(),
      binding: EventsBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.eventDetail,
      page: () => const EventDetailView(),
      binding: EventsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.createEvent,
      page: () => const CreateEventView(),
      binding: EventsBinding(),
      transition: Transition.downToUp,
    ),
    
    // Donations Routes
    GetPage(
      name: AppRoutes.donations,
      page: () => const DonationsView(),
      binding: DonationsBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.campaignDetail,
      page: () => const CampaignDetailView(),
      binding: DonationsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.makeDonation,
      page: () => const DonationFormView(),
      binding: DonationsBinding(),
      transition: Transition.downToUp,
    ),
    
    // Products Routes
    GetPage(
      name: AppRoutes.products,
      page: () => const ProductsListView(),
      binding: ProductsBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.productDetail,
      page: () => const ProductDetailView(),
      binding: ProductsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.cart,
      page: () => const CartView(),
      binding: ProductsBinding(),
      transition: Transition.rightToLeft,
    ),
    
    // Profile Routes
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.editProfile,
      page: () => const EditProfileView(),
      binding: ProfileBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      binding: ProfileBinding(),
      transition: Transition.rightToLeft,
    ),
  ];
  
  // Helper method to check if a route is protected
  static bool _isProtectedRoute(String route) {
    const publicRoutes = [
      AppRoutes.splash,
      AppRoutes.login,
      AppRoutes.register,
      AppRoutes.forgotPassword,
      AppRoutes.resetPassword,
    ];
    return !publicRoutes.contains(route);
  }
}