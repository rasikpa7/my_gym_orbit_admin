class AppConstants {
  // App Info
  static const String appName = 'Gym Orbit Admin';
  static const String appVersion = '1.0.0';
  
  // Firebase Collections
  static const String gymsCollection = 'gyms';
  static const String usersCollection = 'users';
  static const String membersCollection = 'members';
  static const String attendanceCollection = 'attendance';
  static const String membershipsCollection = 'memberships';
  static const String paymentsCollection = 'payments';
  static const String classesCollection = 'classes';
  static const String trainersCollection = 'trainers';
  static const String equipmentCollection = 'equipment';
  static const String reportsCollection = 'reports';
  static const String notificationsCollection = 'notifications';
  
  // User Roles
  static const String ownerRole = 'owner';
  static const String trainerRole = 'trainer';
  
  // Storage Paths
  static const String profileImagesPath = 'profile_images';
  static const String gymImagesPath = 'gym_images';
  static const String equipmentImagesPath = 'equipment_images';
  
  // Shared Preferences Keys
  static const String userTokenKey = 'user_token';
  static const String userRoleKey = 'user_role';
  static const String selectedGymKey = 'selected_gym';
  static const String themeKey = 'theme_mode';
  
  // API Endpoints
  static const String baseUrl = 'https://api.gymorbit.com';
  static const String authEndpoint = '/auth';
  static const String membersEndpoint = '/members';
  static const String attendanceEndpoint = '/attendance';
  static const String paymentsEndpoint = '/payments';
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm';
  static const String displayDateFormat = 'MMM dd, yyyy';
  static const String displayTimeFormat = 'h:mm a';
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxNameLength = 50;
  static const int maxDescriptionLength = 500;
  
  // File Upload
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'webp'];
}
