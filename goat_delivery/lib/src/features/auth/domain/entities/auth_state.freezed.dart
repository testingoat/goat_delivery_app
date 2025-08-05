// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AuthState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)
        $default, {
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)
        authenticated,
    required TResult Function(String? error) unauthenticated,
    required TResult Function(String email, String token)
        emailVerificationRequired,
    required TResult Function(String phoneNumber, String token)
        phoneVerificationRequired,
    required TResult Function(User user, String token, int? currentStep)
        onboardingRequired,
    required TResult Function(String message, String? code) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult? Function(String? error)? unauthenticated,
    TResult? Function(String email, String token)? emailVerificationRequired,
    TResult? Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult? Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult? Function(String message, String? code)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult Function(String? error)? unauthenticated,
    TResult Function(String email, String token)? emailVerificationRequired,
    TResult Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthState value) $default, {
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_EmailVerificationRequired value)
        emailVerificationRequired,
    required TResult Function(_PhoneVerificationRequired value)
        phoneVerificationRequired,
    required TResult Function(_OnboardingRequired value) onboardingRequired,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthState value)? $default, {
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult? Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult? Function(_OnboardingRequired value)? onboardingRequired,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthState value)? $default, {
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult Function(_OnboardingRequired value)? onboardingRequired,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AuthStateImplCopyWith<$Res> {
  factory _$$AuthStateImplCopyWith(
          _$AuthStateImpl value, $Res Function(_$AuthStateImpl) then) =
      __$$AuthStateImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {AuthStatus status,
      User? user,
      String? token,
      String? refreshToken,
      DateTime? tokenExpiresAt,
      String? error,
      bool? isLoading,
      bool? hasCompletedOnboarding,
      int? onboardingStep,
      bool? isEmailVerificationPending,
      bool? isPhoneVerificationPending,
      String? verificationEmail,
      String? verificationPhone,
      DateTime? lastLoginAt,
      String? deviceId,
      String? fcmToken});

  $UserCopyWith<$Res>? get user;
}

/// @nodoc
class __$$AuthStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthStateImpl>
    implements _$$AuthStateImplCopyWith<$Res> {
  __$$AuthStateImplCopyWithImpl(
      _$AuthStateImpl _value, $Res Function(_$AuthStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? user = freezed,
    Object? token = freezed,
    Object? refreshToken = freezed,
    Object? tokenExpiresAt = freezed,
    Object? error = freezed,
    Object? isLoading = freezed,
    Object? hasCompletedOnboarding = freezed,
    Object? onboardingStep = freezed,
    Object? isEmailVerificationPending = freezed,
    Object? isPhoneVerificationPending = freezed,
    Object? verificationEmail = freezed,
    Object? verificationPhone = freezed,
    Object? lastLoginAt = freezed,
    Object? deviceId = freezed,
    Object? fcmToken = freezed,
  }) {
    return _then(_$AuthStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AuthStatus,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      refreshToken: freezed == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenExpiresAt: freezed == tokenExpiresAt
          ? _value.tokenExpiresAt
          : tokenExpiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      isLoading: freezed == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool?,
      hasCompletedOnboarding: freezed == hasCompletedOnboarding
          ? _value.hasCompletedOnboarding
          : hasCompletedOnboarding // ignore: cast_nullable_to_non_nullable
              as bool?,
      onboardingStep: freezed == onboardingStep
          ? _value.onboardingStep
          : onboardingStep // ignore: cast_nullable_to_non_nullable
              as int?,
      isEmailVerificationPending: freezed == isEmailVerificationPending
          ? _value.isEmailVerificationPending
          : isEmailVerificationPending // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPhoneVerificationPending: freezed == isPhoneVerificationPending
          ? _value.isPhoneVerificationPending
          : isPhoneVerificationPending // ignore: cast_nullable_to_non_nullable
              as bool?,
      verificationEmail: freezed == verificationEmail
          ? _value.verificationEmail
          : verificationEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      verificationPhone: freezed == verificationPhone
          ? _value.verificationPhone
          : verificationPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      lastLoginAt: freezed == lastLoginAt
          ? _value.lastLoginAt
          : lastLoginAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deviceId: freezed == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      fcmToken: freezed == fcmToken
          ? _value.fcmToken
          : fcmToken // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$AuthStateImpl implements _AuthState {
  const _$AuthStateImpl(
      {required this.status,
      this.user,
      this.token,
      this.refreshToken,
      this.tokenExpiresAt,
      this.error,
      this.isLoading,
      this.hasCompletedOnboarding,
      this.onboardingStep,
      this.isEmailVerificationPending,
      this.isPhoneVerificationPending,
      this.verificationEmail,
      this.verificationPhone,
      this.lastLoginAt,
      this.deviceId,
      this.fcmToken});

  @override
  final AuthStatus status;
  @override
  final User? user;
  @override
  final String? token;
  @override
  final String? refreshToken;
  @override
  final DateTime? tokenExpiresAt;
  @override
  final String? error;
  @override
  final bool? isLoading;
// Onboarding state
  @override
  final bool? hasCompletedOnboarding;
  @override
  final int? onboardingStep;
// Verification state
  @override
  final bool? isEmailVerificationPending;
  @override
  final bool? isPhoneVerificationPending;
  @override
  final String? verificationEmail;
  @override
  final String? verificationPhone;
// Session info
  @override
  final DateTime? lastLoginAt;
  @override
  final String? deviceId;
  @override
  final String? fcmToken;

  @override
  String toString() {
    return 'AuthState(status: $status, user: $user, token: $token, refreshToken: $refreshToken, tokenExpiresAt: $tokenExpiresAt, error: $error, isLoading: $isLoading, hasCompletedOnboarding: $hasCompletedOnboarding, onboardingStep: $onboardingStep, isEmailVerificationPending: $isEmailVerificationPending, isPhoneVerificationPending: $isPhoneVerificationPending, verificationEmail: $verificationEmail, verificationPhone: $verificationPhone, lastLoginAt: $lastLoginAt, deviceId: $deviceId, fcmToken: $fcmToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.tokenExpiresAt, tokenExpiresAt) ||
                other.tokenExpiresAt == tokenExpiresAt) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.hasCompletedOnboarding, hasCompletedOnboarding) ||
                other.hasCompletedOnboarding == hasCompletedOnboarding) &&
            (identical(other.onboardingStep, onboardingStep) ||
                other.onboardingStep == onboardingStep) &&
            (identical(other.isEmailVerificationPending,
                    isEmailVerificationPending) ||
                other.isEmailVerificationPending ==
                    isEmailVerificationPending) &&
            (identical(other.isPhoneVerificationPending,
                    isPhoneVerificationPending) ||
                other.isPhoneVerificationPending ==
                    isPhoneVerificationPending) &&
            (identical(other.verificationEmail, verificationEmail) ||
                other.verificationEmail == verificationEmail) &&
            (identical(other.verificationPhone, verificationPhone) ||
                other.verificationPhone == verificationPhone) &&
            (identical(other.lastLoginAt, lastLoginAt) ||
                other.lastLoginAt == lastLoginAt) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.fcmToken, fcmToken) ||
                other.fcmToken == fcmToken));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      user,
      token,
      refreshToken,
      tokenExpiresAt,
      error,
      isLoading,
      hasCompletedOnboarding,
      onboardingStep,
      isEmailVerificationPending,
      isPhoneVerificationPending,
      verificationEmail,
      verificationPhone,
      lastLoginAt,
      deviceId,
      fcmToken);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthStateImplCopyWith<_$AuthStateImpl> get copyWith =>
      __$$AuthStateImplCopyWithImpl<_$AuthStateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)
        $default, {
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)
        authenticated,
    required TResult Function(String? error) unauthenticated,
    required TResult Function(String email, String token)
        emailVerificationRequired,
    required TResult Function(String phoneNumber, String token)
        phoneVerificationRequired,
    required TResult Function(User user, String token, int? currentStep)
        onboardingRequired,
    required TResult Function(String message, String? code) error,
  }) {
    return $default(
        status,
        user,
        token,
        refreshToken,
        tokenExpiresAt,
        this.error,
        isLoading,
        hasCompletedOnboarding,
        onboardingStep,
        isEmailVerificationPending,
        isPhoneVerificationPending,
        verificationEmail,
        verificationPhone,
        lastLoginAt,
        deviceId,
        fcmToken);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult? Function(String? error)? unauthenticated,
    TResult? Function(String email, String token)? emailVerificationRequired,
    TResult? Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult? Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult? Function(String message, String? code)? error,
  }) {
    return $default?.call(
        status,
        user,
        token,
        refreshToken,
        tokenExpiresAt,
        this.error,
        isLoading,
        hasCompletedOnboarding,
        onboardingStep,
        isEmailVerificationPending,
        isPhoneVerificationPending,
        verificationEmail,
        verificationPhone,
        lastLoginAt,
        deviceId,
        fcmToken);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult Function(String? error)? unauthenticated,
    TResult Function(String email, String token)? emailVerificationRequired,
    TResult Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(
          status,
          user,
          token,
          refreshToken,
          tokenExpiresAt,
          this.error,
          isLoading,
          hasCompletedOnboarding,
          onboardingStep,
          isEmailVerificationPending,
          isPhoneVerificationPending,
          verificationEmail,
          verificationPhone,
          lastLoginAt,
          deviceId,
          fcmToken);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthState value) $default, {
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_EmailVerificationRequired value)
        emailVerificationRequired,
    required TResult Function(_PhoneVerificationRequired value)
        phoneVerificationRequired,
    required TResult Function(_OnboardingRequired value) onboardingRequired,
    required TResult Function(_Error value) error,
  }) {
    return $default(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthState value)? $default, {
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult? Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult? Function(_OnboardingRequired value)? onboardingRequired,
    TResult? Function(_Error value)? error,
  }) {
    return $default?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthState value)? $default, {
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult Function(_OnboardingRequired value)? onboardingRequired,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if ($default != null) {
      return $default(this);
    }
    return orElse();
  }
}

abstract class _AuthState implements AuthState {
  const factory _AuthState(
      {required final AuthStatus status,
      final User? user,
      final String? token,
      final String? refreshToken,
      final DateTime? tokenExpiresAt,
      final String? error,
      final bool? isLoading,
      final bool? hasCompletedOnboarding,
      final int? onboardingStep,
      final bool? isEmailVerificationPending,
      final bool? isPhoneVerificationPending,
      final String? verificationEmail,
      final String? verificationPhone,
      final DateTime? lastLoginAt,
      final String? deviceId,
      final String? fcmToken}) = _$AuthStateImpl;

  AuthStatus get status;
  User? get user;
  String? get token;
  String? get refreshToken;
  DateTime? get tokenExpiresAt;
  String? get error;
  bool? get isLoading; // Onboarding state
  bool? get hasCompletedOnboarding;
  int? get onboardingStep; // Verification state
  bool? get isEmailVerificationPending;
  bool? get isPhoneVerificationPending;
  String? get verificationEmail;
  String? get verificationPhone; // Session info
  DateTime? get lastLoginAt;
  String? get deviceId;
  String? get fcmToken;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthStateImplCopyWith<_$AuthStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'AuthState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)
        $default, {
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)
        authenticated,
    required TResult Function(String? error) unauthenticated,
    required TResult Function(String email, String token)
        emailVerificationRequired,
    required TResult Function(String phoneNumber, String token)
        phoneVerificationRequired,
    required TResult Function(User user, String token, int? currentStep)
        onboardingRequired,
    required TResult Function(String message, String? code) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult? Function(String? error)? unauthenticated,
    TResult? Function(String email, String token)? emailVerificationRequired,
    TResult? Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult? Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult? Function(String message, String? code)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult Function(String? error)? unauthenticated,
    TResult Function(String email, String token)? emailVerificationRequired,
    TResult Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthState value) $default, {
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_EmailVerificationRequired value)
        emailVerificationRequired,
    required TResult Function(_PhoneVerificationRequired value)
        phoneVerificationRequired,
    required TResult Function(_OnboardingRequired value) onboardingRequired,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthState value)? $default, {
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult? Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult? Function(_OnboardingRequired value)? onboardingRequired,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthState value)? $default, {
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult Function(_OnboardingRequired value)? onboardingRequired,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements AuthState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'AuthState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)
        $default, {
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)
        authenticated,
    required TResult Function(String? error) unauthenticated,
    required TResult Function(String email, String token)
        emailVerificationRequired,
    required TResult Function(String phoneNumber, String token)
        phoneVerificationRequired,
    required TResult Function(User user, String token, int? currentStep)
        onboardingRequired,
    required TResult Function(String message, String? code) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult? Function(String? error)? unauthenticated,
    TResult? Function(String email, String token)? emailVerificationRequired,
    TResult? Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult? Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult? Function(String message, String? code)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult Function(String? error)? unauthenticated,
    TResult Function(String email, String token)? emailVerificationRequired,
    TResult Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthState value) $default, {
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_EmailVerificationRequired value)
        emailVerificationRequired,
    required TResult Function(_PhoneVerificationRequired value)
        phoneVerificationRequired,
    required TResult Function(_OnboardingRequired value) onboardingRequired,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthState value)? $default, {
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult? Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult? Function(_OnboardingRequired value)? onboardingRequired,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthState value)? $default, {
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult Function(_OnboardingRequired value)? onboardingRequired,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements AuthState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$AuthenticatedImplCopyWith<$Res> {
  factory _$$AuthenticatedImplCopyWith(
          _$AuthenticatedImpl value, $Res Function(_$AuthenticatedImpl) then) =
      __$$AuthenticatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {User user,
      String token,
      String? refreshToken,
      DateTime? tokenExpiresAt,
      bool? hasCompletedOnboarding});

  $UserCopyWith<$Res> get user;
}

/// @nodoc
class __$$AuthenticatedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthenticatedImpl>
    implements _$$AuthenticatedImplCopyWith<$Res> {
  __$$AuthenticatedImplCopyWithImpl(
      _$AuthenticatedImpl _value, $Res Function(_$AuthenticatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? token = null,
    Object? refreshToken = freezed,
    Object? tokenExpiresAt = freezed,
    Object? hasCompletedOnboarding = freezed,
  }) {
    return _then(_$AuthenticatedImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: freezed == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
      tokenExpiresAt: freezed == tokenExpiresAt
          ? _value.tokenExpiresAt
          : tokenExpiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      hasCompletedOnboarding: freezed == hasCompletedOnboarding
          ? _value.hasCompletedOnboarding
          : hasCompletedOnboarding // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get user {
    return $UserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$AuthenticatedImpl implements _Authenticated {
  const _$AuthenticatedImpl(
      {required this.user,
      required this.token,
      this.refreshToken,
      this.tokenExpiresAt,
      this.hasCompletedOnboarding});

  @override
  final User user;
  @override
  final String token;
  @override
  final String? refreshToken;
  @override
  final DateTime? tokenExpiresAt;
  @override
  final bool? hasCompletedOnboarding;

  @override
  String toString() {
    return 'AuthState.authenticated(user: $user, token: $token, refreshToken: $refreshToken, tokenExpiresAt: $tokenExpiresAt, hasCompletedOnboarding: $hasCompletedOnboarding)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthenticatedImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.tokenExpiresAt, tokenExpiresAt) ||
                other.tokenExpiresAt == tokenExpiresAt) &&
            (identical(other.hasCompletedOnboarding, hasCompletedOnboarding) ||
                other.hasCompletedOnboarding == hasCompletedOnboarding));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user, token, refreshToken,
      tokenExpiresAt, hasCompletedOnboarding);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthenticatedImplCopyWith<_$AuthenticatedImpl> get copyWith =>
      __$$AuthenticatedImplCopyWithImpl<_$AuthenticatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)
        $default, {
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)
        authenticated,
    required TResult Function(String? error) unauthenticated,
    required TResult Function(String email, String token)
        emailVerificationRequired,
    required TResult Function(String phoneNumber, String token)
        phoneVerificationRequired,
    required TResult Function(User user, String token, int? currentStep)
        onboardingRequired,
    required TResult Function(String message, String? code) error,
  }) {
    return authenticated(
        user, token, refreshToken, tokenExpiresAt, hasCompletedOnboarding);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult? Function(String? error)? unauthenticated,
    TResult? Function(String email, String token)? emailVerificationRequired,
    TResult? Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult? Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult? Function(String message, String? code)? error,
  }) {
    return authenticated?.call(
        user, token, refreshToken, tokenExpiresAt, hasCompletedOnboarding);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult Function(String? error)? unauthenticated,
    TResult Function(String email, String token)? emailVerificationRequired,
    TResult Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(
          user, token, refreshToken, tokenExpiresAt, hasCompletedOnboarding);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthState value) $default, {
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_EmailVerificationRequired value)
        emailVerificationRequired,
    required TResult Function(_PhoneVerificationRequired value)
        phoneVerificationRequired,
    required TResult Function(_OnboardingRequired value) onboardingRequired,
    required TResult Function(_Error value) error,
  }) {
    return authenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthState value)? $default, {
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult? Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult? Function(_OnboardingRequired value)? onboardingRequired,
    TResult? Function(_Error value)? error,
  }) {
    return authenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthState value)? $default, {
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult Function(_OnboardingRequired value)? onboardingRequired,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(this);
    }
    return orElse();
  }
}

abstract class _Authenticated implements AuthState {
  const factory _Authenticated(
      {required final User user,
      required final String token,
      final String? refreshToken,
      final DateTime? tokenExpiresAt,
      final bool? hasCompletedOnboarding}) = _$AuthenticatedImpl;

  User get user;
  String get token;
  String? get refreshToken;
  DateTime? get tokenExpiresAt;
  bool? get hasCompletedOnboarding;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthenticatedImplCopyWith<_$AuthenticatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnauthenticatedImplCopyWith<$Res> {
  factory _$$UnauthenticatedImplCopyWith(_$UnauthenticatedImpl value,
          $Res Function(_$UnauthenticatedImpl) then) =
      __$$UnauthenticatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? error});
}

/// @nodoc
class __$$UnauthenticatedImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$UnauthenticatedImpl>
    implements _$$UnauthenticatedImplCopyWith<$Res> {
  __$$UnauthenticatedImplCopyWithImpl(
      _$UnauthenticatedImpl _value, $Res Function(_$UnauthenticatedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
  }) {
    return _then(_$UnauthenticatedImpl(
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$UnauthenticatedImpl implements _Unauthenticated {
  const _$UnauthenticatedImpl({this.error});

  @override
  final String? error;

  @override
  String toString() {
    return 'AuthState.unauthenticated(error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnauthenticatedImpl &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnauthenticatedImplCopyWith<_$UnauthenticatedImpl> get copyWith =>
      __$$UnauthenticatedImplCopyWithImpl<_$UnauthenticatedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)
        $default, {
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)
        authenticated,
    required TResult Function(String? error) unauthenticated,
    required TResult Function(String email, String token)
        emailVerificationRequired,
    required TResult Function(String phoneNumber, String token)
        phoneVerificationRequired,
    required TResult Function(User user, String token, int? currentStep)
        onboardingRequired,
    required TResult Function(String message, String? code) error,
  }) {
    return unauthenticated(this.error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult? Function(String? error)? unauthenticated,
    TResult? Function(String email, String token)? emailVerificationRequired,
    TResult? Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult? Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult? Function(String message, String? code)? error,
  }) {
    return unauthenticated?.call(this.error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult Function(String? error)? unauthenticated,
    TResult Function(String email, String token)? emailVerificationRequired,
    TResult Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated(this.error);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthState value) $default, {
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_EmailVerificationRequired value)
        emailVerificationRequired,
    required TResult Function(_PhoneVerificationRequired value)
        phoneVerificationRequired,
    required TResult Function(_OnboardingRequired value) onboardingRequired,
    required TResult Function(_Error value) error,
  }) {
    return unauthenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthState value)? $default, {
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult? Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult? Function(_OnboardingRequired value)? onboardingRequired,
    TResult? Function(_Error value)? error,
  }) {
    return unauthenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthState value)? $default, {
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult Function(_OnboardingRequired value)? onboardingRequired,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated(this);
    }
    return orElse();
  }
}

abstract class _Unauthenticated implements AuthState {
  const factory _Unauthenticated({final String? error}) = _$UnauthenticatedImpl;

  String? get error;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnauthenticatedImplCopyWith<_$UnauthenticatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$EmailVerificationRequiredImplCopyWith<$Res> {
  factory _$$EmailVerificationRequiredImplCopyWith(
          _$EmailVerificationRequiredImpl value,
          $Res Function(_$EmailVerificationRequiredImpl) then) =
      __$$EmailVerificationRequiredImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String email, String token});
}

/// @nodoc
class __$$EmailVerificationRequiredImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$EmailVerificationRequiredImpl>
    implements _$$EmailVerificationRequiredImplCopyWith<$Res> {
  __$$EmailVerificationRequiredImplCopyWithImpl(
      _$EmailVerificationRequiredImpl _value,
      $Res Function(_$EmailVerificationRequiredImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? token = null,
  }) {
    return _then(_$EmailVerificationRequiredImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$EmailVerificationRequiredImpl implements _EmailVerificationRequired {
  const _$EmailVerificationRequiredImpl(
      {required this.email, required this.token});

  @override
  final String email;
  @override
  final String token;

  @override
  String toString() {
    return 'AuthState.emailVerificationRequired(email: $email, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmailVerificationRequiredImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, token);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmailVerificationRequiredImplCopyWith<_$EmailVerificationRequiredImpl>
      get copyWith => __$$EmailVerificationRequiredImplCopyWithImpl<
          _$EmailVerificationRequiredImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)
        $default, {
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)
        authenticated,
    required TResult Function(String? error) unauthenticated,
    required TResult Function(String email, String token)
        emailVerificationRequired,
    required TResult Function(String phoneNumber, String token)
        phoneVerificationRequired,
    required TResult Function(User user, String token, int? currentStep)
        onboardingRequired,
    required TResult Function(String message, String? code) error,
  }) {
    return emailVerificationRequired(email, token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult? Function(String? error)? unauthenticated,
    TResult? Function(String email, String token)? emailVerificationRequired,
    TResult? Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult? Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult? Function(String message, String? code)? error,
  }) {
    return emailVerificationRequired?.call(email, token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult Function(String? error)? unauthenticated,
    TResult Function(String email, String token)? emailVerificationRequired,
    TResult Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) {
    if (emailVerificationRequired != null) {
      return emailVerificationRequired(email, token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthState value) $default, {
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_EmailVerificationRequired value)
        emailVerificationRequired,
    required TResult Function(_PhoneVerificationRequired value)
        phoneVerificationRequired,
    required TResult Function(_OnboardingRequired value) onboardingRequired,
    required TResult Function(_Error value) error,
  }) {
    return emailVerificationRequired(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthState value)? $default, {
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult? Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult? Function(_OnboardingRequired value)? onboardingRequired,
    TResult? Function(_Error value)? error,
  }) {
    return emailVerificationRequired?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthState value)? $default, {
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult Function(_OnboardingRequired value)? onboardingRequired,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (emailVerificationRequired != null) {
      return emailVerificationRequired(this);
    }
    return orElse();
  }
}

abstract class _EmailVerificationRequired implements AuthState {
  const factory _EmailVerificationRequired(
      {required final String email,
      required final String token}) = _$EmailVerificationRequiredImpl;

  String get email;
  String get token;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmailVerificationRequiredImplCopyWith<_$EmailVerificationRequiredImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PhoneVerificationRequiredImplCopyWith<$Res> {
  factory _$$PhoneVerificationRequiredImplCopyWith(
          _$PhoneVerificationRequiredImpl value,
          $Res Function(_$PhoneVerificationRequiredImpl) then) =
      __$$PhoneVerificationRequiredImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String phoneNumber, String token});
}

/// @nodoc
class __$$PhoneVerificationRequiredImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$PhoneVerificationRequiredImpl>
    implements _$$PhoneVerificationRequiredImplCopyWith<$Res> {
  __$$PhoneVerificationRequiredImplCopyWithImpl(
      _$PhoneVerificationRequiredImpl _value,
      $Res Function(_$PhoneVerificationRequiredImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phoneNumber = null,
    Object? token = null,
  }) {
    return _then(_$PhoneVerificationRequiredImpl(
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PhoneVerificationRequiredImpl implements _PhoneVerificationRequired {
  const _$PhoneVerificationRequiredImpl(
      {required this.phoneNumber, required this.token});

  @override
  final String phoneNumber;
  @override
  final String token;

  @override
  String toString() {
    return 'AuthState.phoneVerificationRequired(phoneNumber: $phoneNumber, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhoneVerificationRequiredImpl &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, phoneNumber, token);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PhoneVerificationRequiredImplCopyWith<_$PhoneVerificationRequiredImpl>
      get copyWith => __$$PhoneVerificationRequiredImplCopyWithImpl<
          _$PhoneVerificationRequiredImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)
        $default, {
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)
        authenticated,
    required TResult Function(String? error) unauthenticated,
    required TResult Function(String email, String token)
        emailVerificationRequired,
    required TResult Function(String phoneNumber, String token)
        phoneVerificationRequired,
    required TResult Function(User user, String token, int? currentStep)
        onboardingRequired,
    required TResult Function(String message, String? code) error,
  }) {
    return phoneVerificationRequired(phoneNumber, token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult? Function(String? error)? unauthenticated,
    TResult? Function(String email, String token)? emailVerificationRequired,
    TResult? Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult? Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult? Function(String message, String? code)? error,
  }) {
    return phoneVerificationRequired?.call(phoneNumber, token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult Function(String? error)? unauthenticated,
    TResult Function(String email, String token)? emailVerificationRequired,
    TResult Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) {
    if (phoneVerificationRequired != null) {
      return phoneVerificationRequired(phoneNumber, token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthState value) $default, {
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_EmailVerificationRequired value)
        emailVerificationRequired,
    required TResult Function(_PhoneVerificationRequired value)
        phoneVerificationRequired,
    required TResult Function(_OnboardingRequired value) onboardingRequired,
    required TResult Function(_Error value) error,
  }) {
    return phoneVerificationRequired(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthState value)? $default, {
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult? Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult? Function(_OnboardingRequired value)? onboardingRequired,
    TResult? Function(_Error value)? error,
  }) {
    return phoneVerificationRequired?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthState value)? $default, {
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult Function(_OnboardingRequired value)? onboardingRequired,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (phoneVerificationRequired != null) {
      return phoneVerificationRequired(this);
    }
    return orElse();
  }
}

abstract class _PhoneVerificationRequired implements AuthState {
  const factory _PhoneVerificationRequired(
      {required final String phoneNumber,
      required final String token}) = _$PhoneVerificationRequiredImpl;

  String get phoneNumber;
  String get token;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PhoneVerificationRequiredImplCopyWith<_$PhoneVerificationRequiredImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnboardingRequiredImplCopyWith<$Res> {
  factory _$$OnboardingRequiredImplCopyWith(_$OnboardingRequiredImpl value,
          $Res Function(_$OnboardingRequiredImpl) then) =
      __$$OnboardingRequiredImplCopyWithImpl<$Res>;
  @useResult
  $Res call({User user, String token, int? currentStep});

  $UserCopyWith<$Res> get user;
}

/// @nodoc
class __$$OnboardingRequiredImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$OnboardingRequiredImpl>
    implements _$$OnboardingRequiredImplCopyWith<$Res> {
  __$$OnboardingRequiredImplCopyWithImpl(_$OnboardingRequiredImpl _value,
      $Res Function(_$OnboardingRequiredImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? token = null,
    Object? currentStep = freezed,
  }) {
    return _then(_$OnboardingRequiredImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      currentStep: freezed == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get user {
    return $UserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$OnboardingRequiredImpl implements _OnboardingRequired {
  const _$OnboardingRequiredImpl(
      {required this.user, required this.token, this.currentStep});

  @override
  final User user;
  @override
  final String token;
  @override
  final int? currentStep;

  @override
  String toString() {
    return 'AuthState.onboardingRequired(user: $user, token: $token, currentStep: $currentStep)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingRequiredImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.currentStep, currentStep) ||
                other.currentStep == currentStep));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user, token, currentStep);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingRequiredImplCopyWith<_$OnboardingRequiredImpl> get copyWith =>
      __$$OnboardingRequiredImplCopyWithImpl<_$OnboardingRequiredImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)
        $default, {
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)
        authenticated,
    required TResult Function(String? error) unauthenticated,
    required TResult Function(String email, String token)
        emailVerificationRequired,
    required TResult Function(String phoneNumber, String token)
        phoneVerificationRequired,
    required TResult Function(User user, String token, int? currentStep)
        onboardingRequired,
    required TResult Function(String message, String? code) error,
  }) {
    return onboardingRequired(user, token, currentStep);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult? Function(String? error)? unauthenticated,
    TResult? Function(String email, String token)? emailVerificationRequired,
    TResult? Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult? Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult? Function(String message, String? code)? error,
  }) {
    return onboardingRequired?.call(user, token, currentStep);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult Function(String? error)? unauthenticated,
    TResult Function(String email, String token)? emailVerificationRequired,
    TResult Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) {
    if (onboardingRequired != null) {
      return onboardingRequired(user, token, currentStep);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthState value) $default, {
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_EmailVerificationRequired value)
        emailVerificationRequired,
    required TResult Function(_PhoneVerificationRequired value)
        phoneVerificationRequired,
    required TResult Function(_OnboardingRequired value) onboardingRequired,
    required TResult Function(_Error value) error,
  }) {
    return onboardingRequired(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthState value)? $default, {
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult? Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult? Function(_OnboardingRequired value)? onboardingRequired,
    TResult? Function(_Error value)? error,
  }) {
    return onboardingRequired?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthState value)? $default, {
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult Function(_OnboardingRequired value)? onboardingRequired,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (onboardingRequired != null) {
      return onboardingRequired(this);
    }
    return orElse();
  }
}

abstract class _OnboardingRequired implements AuthState {
  const factory _OnboardingRequired(
      {required final User user,
      required final String token,
      final int? currentStep}) = _$OnboardingRequiredImpl;

  User get user;
  String get token;
  int? get currentStep;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnboardingRequiredImplCopyWith<_$OnboardingRequiredImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(_$ErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl({required this.message, this.code});

  @override
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'AuthState.error(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)
        $default, {
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)
        authenticated,
    required TResult Function(String? error) unauthenticated,
    required TResult Function(String email, String token)
        emailVerificationRequired,
    required TResult Function(String phoneNumber, String token)
        phoneVerificationRequired,
    required TResult Function(User user, String token, int? currentStep)
        onboardingRequired,
    required TResult Function(String message, String? code) error,
  }) {
    return error(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult? Function(String? error)? unauthenticated,
    TResult? Function(String email, String token)? emailVerificationRequired,
    TResult? Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult? Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult? Function(String message, String? code)? error,
  }) {
    return error?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AuthStatus status,
            User? user,
            String? token,
            String? refreshToken,
            DateTime? tokenExpiresAt,
            String? error,
            bool? isLoading,
            bool? hasCompletedOnboarding,
            int? onboardingStep,
            bool? isEmailVerificationPending,
            bool? isPhoneVerificationPending,
            String? verificationEmail,
            String? verificationPhone,
            DateTime? lastLoginAt,
            String? deviceId,
            String? fcmToken)?
        $default, {
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(User user, String token, String? refreshToken,
            DateTime? tokenExpiresAt, bool? hasCompletedOnboarding)?
        authenticated,
    TResult Function(String? error)? unauthenticated,
    TResult Function(String email, String token)? emailVerificationRequired,
    TResult Function(String phoneNumber, String token)?
        phoneVerificationRequired,
    TResult Function(User user, String token, int? currentStep)?
        onboardingRequired,
    TResult Function(String message, String? code)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_AuthState value) $default, {
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Authenticated value) authenticated,
    required TResult Function(_Unauthenticated value) unauthenticated,
    required TResult Function(_EmailVerificationRequired value)
        emailVerificationRequired,
    required TResult Function(_PhoneVerificationRequired value)
        phoneVerificationRequired,
    required TResult Function(_OnboardingRequired value) onboardingRequired,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_AuthState value)? $default, {
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Authenticated value)? authenticated,
    TResult? Function(_Unauthenticated value)? unauthenticated,
    TResult? Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult? Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult? Function(_OnboardingRequired value)? onboardingRequired,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_AuthState value)? $default, {
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Authenticated value)? authenticated,
    TResult Function(_Unauthenticated value)? unauthenticated,
    TResult Function(_EmailVerificationRequired value)?
        emailVerificationRequired,
    TResult Function(_PhoneVerificationRequired value)?
        phoneVerificationRequired,
    TResult Function(_OnboardingRequired value)? onboardingRequired,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements AuthState {
  const factory _Error({required final String message, final String? code}) =
      _$ErrorImpl;

  String get message;
  String? get code;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
