/// Storage Keys untuk Local Storage
class StorageConstants {
  // Auth
  static const String token = 'auth_token';
  static const String isLoggedIn = 'is_logged_in';
  static const String userId = 'user_id';
  static const String userEmail = 'user_email';
  static const String userName = 'user_name';
  static const String userRole = 'user_role';
  
  // Onboarding
  static const String isFirstTime = 'is_first_time';
  static const String hasSeenOnboarding = 'has_seen_onboarding';
  // Settings
  static const String savedEmail = 'saved_email';
  
  // Auth Keys
  static List<String> get authKeys => [
    token,
    isLoggedIn,
    userId,
    userEmail,
    userName,
    userRole,
  ];
}