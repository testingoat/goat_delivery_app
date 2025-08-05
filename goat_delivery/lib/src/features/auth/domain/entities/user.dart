import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

/// User entity representing authenticated users in GOAT DELIVERY
/// 
/// Supports both customer and driver user types with role-based access
@freezed
class User with _$User {
  const factory User({
    required String id,
    required String email,
    required String phoneNumber,
    required String firstName,
    required String lastName,
    required UserRole role,
    required UserStatus status,
    String? profileImageUrl,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    double? latitude,
    double? longitude,
    DateTime? emailVerifiedAt,
    DateTime? phoneVerifiedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    
    // Driver-specific fields
    String? licenseNumber,
    String? vehicleType,
    String? vehicleNumber,
    String? vehiclePlate,
    bool? isAvailable,
    double? rating,
    int? totalDeliveries,
    
    // Customer-specific fields
    List<String>? favoriteCategories,
    String? preferredPaymentMethod,
    bool? notificationsEnabled,
    bool? locationSharingEnabled,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

/// User roles in the GOAT DELIVERY system
@JsonEnum()
enum UserRole {
  @JsonValue('customer')
  customer,
  
  @JsonValue('driver')
  driver,
  
  @JsonValue('admin')
  admin,
  
  @JsonValue('seller')
  seller,
}

/// User account status
@JsonEnum()
enum UserStatus {
  @JsonValue('active')
  active,
  
  @JsonValue('inactive')
  inactive,
  
  @JsonValue('suspended')
  suspended,
  
  @JsonValue('pending_verification')
  pendingVerification,
  
  @JsonValue('banned')
  banned,
}

/// Extension methods for User entity
extension UserExtensions on User {
  /// Get user's full name
  String get fullName => '$firstName $lastName';
  
  /// Check if user is a customer
  bool get isCustomer => role == UserRole.customer;
  
  /// Check if user is a driver
  bool get isDriver => role == UserRole.driver;
  
  /// Check if user is an admin
  bool get isAdmin => role == UserRole.admin;
  
  /// Check if user is a seller
  bool get isSeller => role == UserRole.seller;
  
  /// Check if user account is active
  bool get isActive => status == UserStatus.active;
  
  /// Check if user email is verified
  bool get isEmailVerified => emailVerifiedAt != null;
  
  /// Check if user phone is verified
  bool get isPhoneVerified => phoneVerifiedAt != null;
  
  /// Check if user is fully verified
  bool get isFullyVerified => isEmailVerified && isPhoneVerified;
  
  /// Check if user has complete profile
  bool get hasCompleteProfile {
    final basicInfo = firstName.isNotEmpty && 
                     lastName.isNotEmpty && 
                     email.isNotEmpty && 
                     phoneNumber.isNotEmpty;
    
    if (isDriver) {
      return basicInfo && 
             licenseNumber != null && 
             vehicleType != null && 
             vehicleNumber != null;
    }
    
    return basicInfo;
  }
  
  /// Get user's location as a formatted string
  String? get formattedAddress {
    if (address == null) return null;
    
    final parts = <String>[];
    if (address!.isNotEmpty) parts.add(address!);
    if (city != null && city!.isNotEmpty) parts.add(city!);
    if (state != null && state!.isNotEmpty) parts.add(state!);
    if (zipCode != null && zipCode!.isNotEmpty) parts.add(zipCode!);
    
    return parts.isEmpty ? null : parts.join(', ');
  }
  
  /// Get driver rating as formatted string
  String get formattedRating {
    if (rating == null) return 'No rating';
    return '${rating!.toStringAsFixed(1)} ⭐';
  }
  
  /// Get total deliveries as formatted string
  String get formattedDeliveries {
    if (totalDeliveries == null) return '0 deliveries';
    return '$totalDeliveries ${totalDeliveries == 1 ? 'delivery' : 'deliveries'}';
  }
}

/// User role extensions
extension UserRoleExtensions on UserRole {
  /// Get display name for user role
  String get displayName {
    switch (this) {
      case UserRole.customer:
        return 'Customer';
      case UserRole.driver:
        return 'Driver';
      case UserRole.admin:
        return 'Admin';
      case UserRole.seller:
        return 'Seller';
    }
  }
  
  /// Get role description
  String get description {
    switch (this) {
      case UserRole.customer:
        return 'Order premium livestock & meat products';
      case UserRole.driver:
        return 'Deliver orders to customers';
      case UserRole.admin:
        return 'Manage the platform and users';
      case UserRole.seller:
        return 'Sell livestock & meat products';
    }
  }
  
  /// Get role icon
  String get icon {
    switch (this) {
      case UserRole.customer:
        return '🛒';
      case UserRole.driver:
        return '🚚';
      case UserRole.admin:
        return '👨‍💼';
      case UserRole.seller:
        return '🏪';
    }
  }
}

/// User status extensions
extension UserStatusExtensions on UserStatus {
  /// Get display name for user status
  String get displayName {
    switch (this) {
      case UserStatus.active:
        return 'Active';
      case UserStatus.inactive:
        return 'Inactive';
      case UserStatus.suspended:
        return 'Suspended';
      case UserStatus.pendingVerification:
        return 'Pending Verification';
      case UserStatus.banned:
        return 'Banned';
    }
  }
  
  /// Get status color
  String get colorHex {
    switch (this) {
      case UserStatus.active:
        return '#4CAF50'; // Green
      case UserStatus.inactive:
        return '#9E9E9E'; // Grey
      case UserStatus.suspended:
        return '#FF9800'; // Orange
      case UserStatus.pendingVerification:
        return '#2196F3'; // Blue
      case UserStatus.banned:
        return '#F44336'; // Red
    }
  }
  
  /// Check if status allows login
  bool get canLogin {
    return this == UserStatus.active || this == UserStatus.pendingVerification;
  }
}
