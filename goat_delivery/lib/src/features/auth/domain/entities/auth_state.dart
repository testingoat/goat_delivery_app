import 'package:freezed_annotation/freezed_annotation.dart';
import 'user.dart';

part 'auth_state.freezed.dart';

/// Authentication state for GOAT DELIVERY app
/// 
/// Represents the current authentication status and user information
@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    required AuthStatus status,
    User? user,
    String? token,
    String? refreshToken,
    DateTime? tokenExpiresAt,
    String? error,
    bool? isLoading,
    
    // Onboarding state
    bool? hasCompletedOnboarding,
    int? onboardingStep,
    
    // Verification state
    bool? isEmailVerificationPending,
    bool? isPhoneVerificationPending,
    String? verificationEmail,
    String? verificationPhone,
    
    // Session info
    DateTime? lastLoginAt,
    String? deviceId,
    String? fcmToken,
  }) = _AuthState;
  
  /// Initial authentication state
  const factory AuthState.initial() = _Initial;
  
  /// Loading state
  const factory AuthState.loading() = _Loading;
  
  /// Authenticated state
  const factory AuthState.authenticated({
    required User user,
    required String token,
    String? refreshToken,
    DateTime? tokenExpiresAt,
    bool? hasCompletedOnboarding,
  }) = _Authenticated;
  
  /// Unauthenticated state
  const factory AuthState.unauthenticated({
    String? error,
  }) = _Unauthenticated;
  
  /// Email verification required state
  const factory AuthState.emailVerificationRequired({
    required String email,
    required String token,
  }) = _EmailVerificationRequired;
  
  /// Phone verification required state
  const factory AuthState.phoneVerificationRequired({
    required String phoneNumber,
    required String token,
  }) = _PhoneVerificationRequired;
  
  /// Onboarding required state
  const factory AuthState.onboardingRequired({
    required User user,
    required String token,
    int? currentStep,
  }) = _OnboardingRequired;
  
  /// Error state
  const factory AuthState.error({
    required String message,
    String? code,
  }) = _Error;
}

/// Authentication status enumeration
@JsonEnum()
enum AuthStatus {
  @JsonValue('initial')
  initial,
  
  @JsonValue('loading')
  loading,
  
  @JsonValue('authenticated')
  authenticated,
  
  @JsonValue('unauthenticated')
  unauthenticated,
  
  @JsonValue('email_verification_required')
  emailVerificationRequired,
  
  @JsonValue('phone_verification_required')
  phoneVerificationRequired,
  
  @JsonValue('onboarding_required')
  onboardingRequired,
  
  @JsonValue('error')
  error,
}

/// Extensions for AuthState
extension AuthStateExtensions on AuthState {
  /// Check if user is authenticated
  bool get isAuthenticated => status == AuthStatus.authenticated && user != null;
  
  /// Check if authentication is in progress
  bool get isLoading => status == AuthStatus.loading || (isLoading ?? false);
  
  /// Check if there's an authentication error
  bool get hasError => status == AuthStatus.error || error != null;
  
  /// Check if email verification is required
  bool get requiresEmailVerification => 
      status == AuthStatus.emailVerificationRequired ||
      (isEmailVerificationPending ?? false);
  
  /// Check if phone verification is required
  bool get requiresPhoneVerification => 
      status == AuthStatus.phoneVerificationRequired ||
      (isPhoneVerificationPending ?? false);
  
  /// Check if onboarding is required
  bool get requiresOnboarding => 
      status == AuthStatus.onboardingRequired ||
      (hasCompletedOnboarding == false);
  
  /// Check if token is expired
  bool get isTokenExpired {
    if (tokenExpiresAt == null) return false;
    return DateTime.now().isAfter(tokenExpiresAt!);
  }
  
  /// Check if token needs refresh (expires in next 5 minutes)
  bool get needsTokenRefresh {
    if (tokenExpiresAt == null) return false;
    final fiveMinutesFromNow = DateTime.now().add(const Duration(minutes: 5));
    return fiveMinutesFromNow.isAfter(tokenExpiresAt!);
  }
  
  /// Get user role safely
  UserRole? get userRole => user?.role;
  
  /// Check if user is customer
  bool get isCustomer => user?.isCustomer ?? false;
  
  /// Check if user is driver
  bool get isDriver => user?.isDriver ?? false;
  
  /// Check if user is admin
  bool get isAdmin => user?.isAdmin ?? false;
  
  /// Check if user is seller
  bool get isSeller => user?.isSeller ?? false;
  
  /// Get error message safely
  String? get errorMessage => error;
  
  /// Get current onboarding step
  int get currentOnboardingStep => onboardingStep ?? 0;
  
  /// Check if user can access the app
  bool get canAccessApp {
    return isAuthenticated && 
           !requiresEmailVerification && 
           !requiresPhoneVerification && 
           !requiresOnboarding;
  }
  
  /// Get next required action
  String? get nextRequiredAction {
    if (!isAuthenticated) return 'login';
    if (requiresEmailVerification) return 'verify_email';
    if (requiresPhoneVerification) return 'verify_phone';
    if (requiresOnboarding) return 'complete_onboarding';
    return null;
  }
}

/// Authentication status extensions
extension AuthStatusExtensions on AuthStatus {
  /// Get display name for auth status
  String get displayName {
    switch (this) {
      case AuthStatus.initial:
        return 'Initializing';
      case AuthStatus.loading:
        return 'Loading';
      case AuthStatus.authenticated:
        return 'Authenticated';
      case AuthStatus.unauthenticated:
        return 'Not Authenticated';
      case AuthStatus.emailVerificationRequired:
        return 'Email Verification Required';
      case AuthStatus.phoneVerificationRequired:
        return 'Phone Verification Required';
      case AuthStatus.onboardingRequired:
        return 'Onboarding Required';
      case AuthStatus.error:
        return 'Error';
    }
  }
  
  /// Check if status represents an authenticated state
  bool get isAuthenticated {
    return this == AuthStatus.authenticated ||
           this == AuthStatus.emailVerificationRequired ||
           this == AuthStatus.phoneVerificationRequired ||
           this == AuthStatus.onboardingRequired;
  }
  
  /// Check if status represents a loading state
  bool get isLoading {
    return this == AuthStatus.loading;
  }
  
  /// Check if status represents an error state
  bool get isError {
    return this == AuthStatus.error;
  }
}
