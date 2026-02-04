<<<<<<< HEAD
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
=======
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

/// Authentication service for managing user sessions and authentication state
class AuthService extends ChangeNotifier {
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserId = 'user_id';
  static const String _keyUserEmail = 'user_email';
  static const String _keyUserName = 'user_name';
  static const String _keyAuthToken = 'auth_token';
  static const String _keyLoginTimestamp = 'login_timestamp';
  static const String _keyProfilePicture = 'profile_picture';

  bool _isLoggedIn = false;
  String? _userId;
  String? _userEmail;
  String? _userName;
  String? _authToken;
  String? _profilePicturePath;

  // Getters
  bool get isLoggedIn => _isLoggedIn;
  String? get userId => _userId;
  String? get userEmail => _userEmail;
  String? get userName => _userName;
  String? get authToken => _authToken;
  String? get profilePicturePath => _profilePicturePath;
  bool get isAuthenticated => _isLoggedIn && _authToken != null;

  /// Initialize and check authentication state
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();

    _isLoggedIn = prefs.getBool(_keyIsLoggedIn) ?? false;
    _userId = prefs.getString(_keyUserId);
    _userEmail = prefs.getString(_keyUserEmail);
    _userName = prefs.getString(_keyUserName);
    _authToken = prefs.getString(_keyAuthToken);
    _profilePicturePath = prefs.getString(_keyProfilePicture);

<<<<<<< HEAD
    // Validate profile picture path still exists
    if (_profilePicturePath != null && !File(_profilePicturePath!).existsSync()) {
      debugPrint('⚠️ Profile picture file not found, clearing path');
      _profilePicturePath = null;
      await prefs.remove(_keyProfilePicture);
    }

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    // Check if session is still valid (e.g., not expired)
    if (_isLoggedIn) {
      final loginTimestamp = prefs.getInt(_keyLoginTimestamp);
      if (loginTimestamp != null) {
        final loginDate = DateTime.fromMillisecondsSinceEpoch(loginTimestamp);
        final now = DateTime.now();
        final sessionDuration = now.difference(loginDate);

        // Session expires after 30 days
        if (sessionDuration.inDays > 30) {
          debugPrint('⚠️ Session expired, logging out');
          await logout();
        }
      }
<<<<<<< HEAD

      debugPrint('✅ Session valid for user: $_userName ($_userEmail)');
    } else {
      debugPrint('ℹ️ No active session found');
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    }

    notifyListeners();
  }

  /// Login with email and password
  Future<bool> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      // TODO: Replace with actual API call
      // For now, simulate authentication
      await Future.delayed(const Duration(seconds: 1));

      // Basic email validation
      if (!_isValidEmail(email)) {
<<<<<<< HEAD
        debugPrint('❌ Login failed: Invalid email format');
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        throw Exception('Invalid email format');
      }

      if (password.length < 6) {
<<<<<<< HEAD
        debugPrint('❌ Login failed: Password too short');
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        throw Exception('Password must be at least 6 characters');
      }

      // Check if user already exists (has saved name)
      final prefs = await SharedPreferences.getInstance();
      final savedName = prefs.getString('user_name');
      final savedEmail = prefs.getString('user_email');
<<<<<<< HEAD
      final savedProfilePic = prefs.getString(_keyProfilePicture);

      // Use saved name if user is logging back in with same email
      final userName =
      (savedEmail == email && savedName != null && savedName.isNotEmpty)
          ? savedName
          : email.split('@').first;
=======

      // Use saved name if user is logging back in with same email
      final userName =
          (savedEmail == email && savedName != null && savedName.isNotEmpty)
              ? savedName
              : email.split('@').first;
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

      // Generate mock user data (replace with API response)
      final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      final authToken = _generateMockToken();

      await _saveAuthData(
        userId: userId,
        email: email,
        userName: userName,
        authToken: authToken,
      );

<<<<<<< HEAD
      // Restore profile picture if it exists for this email
      if (savedEmail == email && savedProfilePic != null && File(savedProfilePic).existsSync()) {
        _profilePicturePath = savedProfilePic;
        notifyListeners();
        debugPrint('✅ Profile picture restored: $savedProfilePic');
      }

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      debugPrint('✅ Login successful: $email (username: $userName)');
      return true;
    } catch (e) {
      debugPrint('❌ Login failed: $e');
      return false;
    }
  }

  /// Sign up with email, password, and name
  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      // TODO: Replace with actual API call
      await Future.delayed(const Duration(seconds: 1));

      // Validation
      if (name.trim().isEmpty) {
        throw Exception('Name is required');
      }

      if (!_isValidEmail(email)) {
        throw Exception('Invalid email format');
      }

      if (password.length < 6) {
        throw Exception('Password must be at least 6 characters');
      }

      // Generate mock user data (replace with API response)
      final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      final authToken = _generateMockToken();

      await _saveAuthData(
        userId: userId,
        email: email,
        userName: name,
        authToken: authToken,
      );

      debugPrint('✅ Sign up successful: $email');
      return true;
    } catch (e) {
      debugPrint('❌ Sign up failed: $e');
      return false;
    }
  }

  /// Login with Google (placeholder)
  Future<bool> loginWithGoogle() async {
    try {
<<<<<<< HEAD
      debugPrint('🔵 Starting Google Sign-In...');
      
      // Initialize Google Sign-In
      final GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: ['email', 'profile'],
        hostedDomain: '', // Empty for all Google accounts
      );

      // Check if already signed in
      final isSignedIn = await googleSignIn.isSignedIn();
      if (isSignedIn) {
        debugPrint('⚠️ Already signed in, disconnecting first...');
        await googleSignIn.disconnect();
      }

      // Trigger the Google Sign-In flow
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      // If user cancels the sign-in
      if (googleUser == null) {
        debugPrint('⚠️ Google Sign-In cancelled by user');
        return false;
      }

      debugPrint('✅ Google account selected: ${googleUser.email}');
      debugPrint('✅ Google account name: ${googleUser.displayName}');

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      debugPrint('✅ Got authentication tokens');

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the Google credential
      final UserCredential userCredential = 
          await FirebaseAuth.instance.signInWithCredential(credential);

      final User? firebaseUser = userCredential.user;

      if (firebaseUser == null) {
        debugPrint('❌ Firebase user is null');
        return false;
      }

      // Extract user information
      final userId = firebaseUser.uid;
      final email = firebaseUser.email ?? googleUser.email;
      final userName = firebaseUser.displayName ?? 
                       googleUser.displayName ??
                       email.split('@').first;
      final authToken = await firebaseUser.getIdToken() ?? _generateMockToken();

      // Save user profile picture URL if available
      if (firebaseUser.photoURL != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('google_profile_picture_url', firebaseUser.photoURL!);
        debugPrint('✅ Google profile picture URL saved: ${firebaseUser.photoURL}');
      }
=======
      // TODO: Implement Google Sign-In
      await Future.delayed(const Duration(seconds: 1));

      // Mock Google user data
      final userId = 'google_user_${DateTime.now().millisecondsSinceEpoch}';
      const email = 'user@gmail.com';
      const userName = 'Google User';
      final authToken = _generateMockToken();
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

      await _saveAuthData(
        userId: userId,
        email: email,
        userName: userName,
        authToken: authToken,
      );

<<<<<<< HEAD
      debugPrint('✅ Google login successful: $email');
      debugPrint('✅ User name: $userName');
      debugPrint('✅ User ID: $userId');
      
      return true;
    } on FirebaseAuthException catch (e) {
      debugPrint('❌ Firebase Auth Error: ${e.code} - ${e.message}');
      debugPrint('Full error: $e');
      return false;
    } catch (e, stackTrace) {
      debugPrint('❌ Google login failed: $e');
      debugPrint('Error type: ${e.runtimeType}');
      debugPrint('Stack trace: $stackTrace');
      
      // Check for specific error codes
      if (e.toString().contains('ApiException: 10')) {
        debugPrint('⚠️ Error 10: Google Sign-In configuration issue');
        debugPrint('⚠️ Please ensure:');
        debugPrint('   1. Google Cloud Console project is set up');
        debugPrint('   2. SHA-1 fingerprint of signing key is registered');
        debugPrint('   3. google-services.json is properly configured');
        debugPrint('   4. Android app ID matches in Google Console');
      }
      
=======
      debugPrint('✅ Google login successful');
      return true;
    } catch (e) {
      debugPrint('❌ Google login failed: $e');
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      return false;
    }
  }

  /// Save authentication data to storage
  Future<void> _saveAuthData({
    required String userId,
    required String email,
    required String userName,
    required String authToken,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    _userId = userId;
    _userEmail = email;
    _userName = userName;
    _authToken = authToken;
    _isLoggedIn = true;

    await prefs.setBool(_keyIsLoggedIn, true);
    await prefs.setString(_keyUserId, userId);
    await prefs.setString(_keyUserEmail, email);
    await prefs.setString(_keyUserName, userName);
    await prefs.setString(_keyAuthToken, authToken);
    await prefs.setInt(
        _keyLoginTimestamp, DateTime.now().millisecondsSinceEpoch);

    // Also update legacy UserPreferences
    await prefs.setString('user_name', userName);
    await prefs.setString('user_email', email);
    await prefs.setBool('onboarding_complete', true);

    notifyListeners();
  }

  /// Logout and clear all authentication data
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

<<<<<<< HEAD
    // Sign out from Google if logged in via Google
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn();
      if (await googleSignIn.isSignedIn()) {
        await googleSignIn.signOut();
        debugPrint('✅ Signed out from Google');
      }
      
      // Sign out from Firebase
      await FirebaseAuth.instance.signOut();
      debugPrint('✅ Signed out from Firebase');
    } catch (e) {
      debugPrint('⚠️ Error signing out from Google/Firebase: $e');
    }

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    _isLoggedIn = false;
    _userId = null;
    _userEmail = null;
    _userName = null;
    _authToken = null;

    await prefs.remove(_keyIsLoggedIn);
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyUserEmail);
    await prefs.remove(_keyUserName);
    await prefs.remove(_keyAuthToken);
    await prefs.remove(_keyLoginTimestamp);
<<<<<<< HEAD
    await prefs.remove('google_profile_picture_url');
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

    // Don't clear onboarding_complete to avoid showing onboarding again
    // Don't clear user data (name, email) to allow quick re-login

    notifyListeners();
    debugPrint('✅ Logout successful');
  }

  /// Update user profile
  Future<bool> updateProfile({
    String? name,
    String? email,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (name != null && name.isNotEmpty) {
        _userName = name;
        await prefs.setString(_keyUserName, name);
        await prefs.setString('user_name', name); // Legacy
      }

      if (email != null && _isValidEmail(email)) {
        _userEmail = email;
        await prefs.setString(_keyUserEmail, email);
        await prefs.setString('user_email', email); // Legacy
      }

      notifyListeners();
      debugPrint('✅ Profile updated');
      return true;
    } catch (e) {
      debugPrint('❌ Profile update failed: $e');
      return false;
    }
  }

  /// Update profile picture
  Future<bool> updateProfilePicture(String imagePath) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _profilePicturePath = imagePath;
      await prefs.setString(_keyProfilePicture, imagePath);

      notifyListeners();
      debugPrint('✅ Profile picture updated: $imagePath');
      return true;
    } catch (e) {
      debugPrint('❌ Profile picture update failed: $e');
      return false;
    }
  }

  /// Remove profile picture
  Future<bool> removeProfilePicture() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _profilePicturePath = null;
      await prefs.remove(_keyProfilePicture);

      notifyListeners();
      debugPrint('✅ Profile picture removed');
      return true;
    } catch (e) {
      debugPrint('❌ Profile picture removal failed: $e');
      return false;
    }
  }

  /// Change password (placeholder)
  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      // TODO: Implement password change API call
      await Future.delayed(const Duration(seconds: 1));

      if (newPassword.length < 6) {
        throw Exception('New password must be at least 6 characters');
      }

      debugPrint('✅ Password changed successfully');
      return true;
    } catch (e) {
      debugPrint('❌ Password change failed: $e');
      return false;
    }
  }

  /// Request password reset (placeholder)
  Future<bool> requestPasswordReset(String email) async {
    try {
      if (!_isValidEmail(email)) {
        throw Exception('Invalid email format');
      }

      // TODO: Implement password reset API call
      await Future.delayed(const Duration(seconds: 1));

      debugPrint('✅ Password reset email sent to $email');
      return true;
    } catch (e) {
      debugPrint('❌ Password reset failed: $e');
      return false;
    }
  }

  /// Validate email format
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  /// Generate mock authentication token
  String _generateMockToken() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return 'mock_token_$timestamp';
  }

  /// Check if user has valid session
  bool get hasValidSession {
    return _isLoggedIn && _authToken != null;
  }

  /// Get user display name
  String get displayName {
    return _userName ?? _userEmail ?? 'User';
  }
}
