import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/constants.dart';
import '../models/user.dart';
import 'api_service.dart';

class AuthService {
  final ApiService _apiService = ApiService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Sign up new user
  Future<User> signUp({
    required String email,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    try {
      final response = await _apiService.post(
        AppConstants.signUpEndpoint,
        body: {
          'email': email,
          'password': password,
          if (firstName != null) 'firstName': firstName,
          if (lastName != null) 'lastName': lastName,
        },
      );

      // Store authentication data
      final token = response['token'] as String?;
      final userId = response['user']['id'] as String?;

      if (token != null) {
        await _storage.write(key: AppConstants.authTokenKey, value: token);
      }
      if (userId != null) {
        await _storage.write(key: AppConstants.userIdKey, value: userId);
      }
      if (email.isNotEmpty) {
        await _storage.write(key: AppConstants.userEmailKey, value: email);
      }

      // Create and return User object
      return User.fromJson(response['user']);
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Sign in existing user
  Future<User> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiService.post(
        AppConstants.signInEndpoint,
        body: {
          'email': email,
          'password': password,
        },
      );

      // Store authentication data
      // Sign-in returns session data with token and signInToken
      final token = response['session']?['token'] as String? ?? response['session']?['signInToken'] as String?;
      final sessionId = response['session']?['id'] as String?;
      final userId = response['user']['id'] as String?;

      if (token != null) {
        await _storage.write(key: AppConstants.authTokenKey, value: token);
      }
      if (sessionId != null) {
        await _storage.write(key: AppConstants.sessionIdKey, value: sessionId);
      }
      if (userId != null) {
        await _storage.write(key: AppConstants.userIdKey, value: userId);
      }
      if (email.isNotEmpty) {
        await _storage.write(key: AppConstants.userEmailKey, value: email);
      }

      // Create and return User object
      return User.fromJson(response['user']);
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Sign out current user
  Future<void> signOut() async {
    try {
      final sessionId = await _storage.read(key: AppConstants.sessionIdKey);

      // Only call backend signout if we have a session ID
      if (sessionId != null) {
        try {
          await _apiService.post(
            AppConstants.signOutEndpoint,
            body: {'sessionId': sessionId},
          );
        } catch (e) {
          // Continue even if backend signout fails
          print('Backend signout failed: $e');
        }
      }

      // Clear all stored data
      await _clearStoredData();
    } catch (e) {
      // Clear local data even if server request fails
      await _clearStoredData();
      throw _handleAuthError(e);
    }
  }

  // Get current authenticated user
  Future<User?> getCurrentUser() async {
    try {
      final token = await getAuthToken();
      if (token == null) return null;

      final response = await _apiService.get(
        AppConstants.getCurrentUserEndpoint,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return User.fromJson(response['user']);
    } catch (e) {
      // If token is invalid, clear stored data
      await _clearStoredData();
      return null;
    }
  }

  // Check if user is authenticated
  Future<bool> isAuthenticated() async {
    final token = await getAuthToken();
    return token != null;
  }

  // Get stored auth token
  Future<String?> getAuthToken() async {
    return await _storage.read(key: AppConstants.authTokenKey);
  }

  // Get stored user ID
  Future<String?> getUserId() async {
    return await _storage.read(key: AppConstants.userIdKey);
  }

  // Get stored user email
  Future<String?> getUserEmail() async {
    return await _storage.read(key: AppConstants.userEmailKey);
  }

  // Clear all stored authentication data
  Future<void> _clearStoredData() async {
    await _storage.delete(key: AppConstants.authTokenKey);
    await _storage.delete(key: AppConstants.sessionIdKey);
    await _storage.delete(key: AppConstants.userIdKey);
    await _storage.delete(key: AppConstants.userEmailKey);
  }

  // Handle authentication errors with user-friendly messages
  String _handleAuthError(dynamic error) {
    if (error is ApiException) {
      switch (error.code) {
        case 'EMAIL_EXISTS':
          return 'This email is already registered. Please sign in instead.';
        case 'INVALID_CREDENTIALS':
          return 'Invalid email or password. Please try again.';
        case 'WEAK_PASSWORD':
          return 'Password must be at least 8 characters long.';
        case 'MISSING_FIELDS':
          return 'Please fill in all required fields.';
        case 'NETWORK_ERROR':
          return 'Network error. Please check your internet connection.';
        case 'TIMEOUT':
          return 'Request timeout. Please try again.';
        default:
          return error.message;
      }
    }
    return 'An unexpected error occurred. Please try again.';
  }
}
