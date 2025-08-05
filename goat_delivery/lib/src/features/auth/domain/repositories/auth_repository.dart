import '../entities/user.dart';
import '../entities/auth_state.dart';

/// Authentication repository interface for GOAT DELIVERY
/// 
/// Defines the contract for authentication operations including
/// login, registration, verification, and session management
abstract class AuthRepository {
  /// Get current authentication state
  Stream<AuthState> get authStateStream;
  
  /// Get current auth state synchronously
  AuthState get currentAuthState;
  
  /// Get current user
  User? get currentUser;
  
  /// Check if user is authenticated
  bool get isAuthenticated;
  
  // Authentication Methods
  
  /// Sign in with email and password
  Future<AuthResult> signInWithEmail({
    required String email,
    required String password,
  });
  
  /// Sign in with phone number (OTP-based)
  Future<AuthResult> signInWithPhone({
    required String phoneNumber,
  });
  
  /// Verify phone OTP
  Future<AuthResult> verifyPhoneOtp({
    required String phoneNumber,
    required String otp,
  });
  
  /// Sign up with email and password
  Future<AuthResult> signUpWithEmail({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required UserRole role,
  });
  
  /// Sign up with phone number
  Future<AuthResult> signUpWithPhone({
    required String phoneNumber,
    required String firstName,
    required String lastName,
    required UserRole role,
  });
  
  /// Sign in with Google
  Future<AuthResult> signInWithGoogle();
  
  /// Sign in with Apple (iOS only)
  Future<AuthResult> signInWithApple();
  
  /// Sign out
  Future<void> signOut();
  
  // Verification Methods
  
  /// Send email verification
  Future<bool> sendEmailVerification({String? email});
  
  /// Verify email with token
  Future<AuthResult> verifyEmail({
    required String token,
  });
  
  /// Send phone verification OTP
  Future<bool> sendPhoneVerification({String? phoneNumber});
  
  /// Verify phone with OTP
  Future<AuthResult> verifyPhone({
    required String phoneNumber,
    required String otp,
  });
  
  /// Resend verification code
  Future<bool> resendVerificationCode({
    required VerificationType type,
    String? email,
    String? phoneNumber,
  });
  
  // Password Management
  
  /// Send password reset email
  Future<bool> sendPasswordReset({
    required String email,
  });
  
  /// Reset password with token
  Future<AuthResult> resetPassword({
    required String token,
    required String newPassword,
  });
  
  /// Change password (authenticated user)
  Future<AuthResult> changePassword({
    required String currentPassword,
    required String newPassword,
  });
  
  // Profile Management
  
  /// Update user profile
  Future<AuthResult> updateProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? profileImageUrl,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    double? latitude,
    double? longitude,
    
    // Driver-specific
    String? licenseNumber,
    String? vehicleType,
    String? vehicleNumber,
    String? vehiclePlate,
    
    // Customer-specific
    List<String>? favoriteCategories,
    String? preferredPaymentMethod,
    bool? notificationsEnabled,
    bool? locationSharingEnabled,
  });
  
  /// Upload profile image
  Future<String?> uploadProfileImage({
    required String imagePath,
  });
  
  /// Delete user account
  Future<bool> deleteAccount({
    required String password,
  });
  
  // Session Management
  
  /// Refresh authentication token
  Future<AuthResult> refreshToken();
  
  /// Get stored token
  Future<String?> getStoredToken();
  
  /// Clear stored credentials
  Future<void> clearStoredCredentials();
  
  /// Update FCM token for push notifications
  Future<void> updateFcmToken({
    required String fcmToken,
  });
  
  // Onboarding
  
  /// Mark onboarding as completed
  Future<void> completeOnboarding();
  
  /// Update onboarding step
  Future<void> updateOnboardingStep({
    required int step,
  });
  
  // Driver-specific methods
  
  /// Update driver availability
  Future<AuthResult> updateDriverAvailability({
    required bool isAvailable,
  });
  
  /// Update driver location
  Future<void> updateDriverLocation({
    required double latitude,
    required double longitude,
  });
  
  // Admin methods
  
  /// Get user by ID (admin only)
  Future<User?> getUserById({
    required String userId,
  });
  
  /// Update user status (admin only)
  Future<bool> updateUserStatus({
    required String userId,
    required UserStatus status,
  });
  
  /// Get users list (admin only)
  Future<List<User>> getUsers({
    UserRole? role,
    UserStatus? status,
    int? limit,
    int? offset,
  });
}

/// Authentication result wrapper
class AuthResult {
  final bool success;
  final User? user;
  final String? token;
  final String? refreshToken;
  final DateTime? tokenExpiresAt;
  final String? error;
  final String? errorCode;
  final Map<String, dynamic>? data;
  
  const AuthResult({
    required this.success,
    this.user,
    this.token,
    this.refreshToken,
    this.tokenExpiresAt,
    this.error,
    this.errorCode,
    this.data,
  });
  
  /// Success result
  factory AuthResult.success({
    User? user,
    String? token,
    String? refreshToken,
    DateTime? tokenExpiresAt,
    Map<String, dynamic>? data,
  }) {
    return AuthResult(
      success: true,
      user: user,
      token: token,
      refreshToken: refreshToken,
      tokenExpiresAt: tokenExpiresAt,
      data: data,
    );
  }
  
  /// Error result
  factory AuthResult.error({
    required String error,
    String? errorCode,
    Map<String, dynamic>? data,
  }) {
    return AuthResult(
      success: false,
      error: error,
      errorCode: errorCode,
      data: data,
    );
  }
  
  /// Check if result has user data
  bool get hasUser => user != null;
  
  /// Check if result has token
  bool get hasToken => token != null && token!.isNotEmpty;
  
  /// Check if token is expired
  bool get isTokenExpired {
    if (tokenExpiresAt == null) return false;
    return DateTime.now().isAfter(tokenExpiresAt!);
  }
}

/// Verification type enumeration
enum VerificationType {
  email,
  phone,
}

/// Authentication error codes
class AuthErrorCodes {
  static const String invalidCredentials = 'invalid_credentials';
  static const String userNotFound = 'user_not_found';
  static const String userDisabled = 'user_disabled';
  static const String emailAlreadyInUse = 'email_already_in_use';
  static const String phoneAlreadyInUse = 'phone_already_in_use';
  static const String weakPassword = 'weak_password';
  static const String invalidEmail = 'invalid_email';
  static const String invalidPhoneNumber = 'invalid_phone_number';
  static const String invalidOtp = 'invalid_otp';
  static const String otpExpired = 'otp_expired';
  static const String tooManyRequests = 'too_many_requests';
  static const String networkError = 'network_error';
  static const String serverError = 'server_error';
  static const String tokenExpired = 'token_expired';
  static const String invalidToken = 'invalid_token';
  static const String permissionDenied = 'permission_denied';
  static const String accountSuspended = 'account_suspended';
  static const String accountBanned = 'account_banned';
  static const String verificationRequired = 'verification_required';
  static const String onboardingRequired = 'onboarding_required';
  static const String unknown = 'unknown';
}
