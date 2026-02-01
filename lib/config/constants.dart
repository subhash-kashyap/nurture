class AppConstants {
  // API Configuration
  // Use Mac's local IP for physical iOS device testing
  // For iOS Simulator or Web, use 'http://localhost:9876'
  // For Android Emulator, use 'http://10.0.2.2:9876'
  static const String baseUrl = 'http://192.168.0.7:9876';
  static const String apiPrefix = '/api';
  
  // API Endpoints
  static const String signUpEndpoint = '$apiPrefix/auth/signup';
  static const String signInEndpoint = '$apiPrefix/auth/signin';
  static const String signOutEndpoint = '$apiPrefix/auth/signout';
  static const String getCurrentUserEndpoint = '$apiPrefix/auth/me';
  static const String getUserProfileEndpoint = '$apiPrefix/users/profile';
  static const String updateUserProfileEndpoint = '$apiPrefix/users/profile';
  
  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String sessionIdKey = 'session_id';
  static const String userIdKey = 'user_id';
  static const String userEmailKey = 'user_email';
  
  // App Configuration
  static const int requestTimeout = 30; // seconds
  static const int minPasswordLength = 8;
}
