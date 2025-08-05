import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';
part 'product.g.dart';

/// Product entity for GOAT DELIVERY marketplace
/// 
/// Represents livestock and meat products with detailed specifications
@freezed
class Product with _$Product {
  const factory Product({
    required String id,
    required String name,
    required String description,
    required ProductCategory category,
    required ProductType type,
    required double price,
    required String currency,
    required int stockQuantity,
    required String unit, // kg, piece, etc.
    required String sellerId,
    required String sellerName,
    required ProductStatus status,
    
    // Product Images
    required List<String> imageUrls,
    String? thumbnailUrl,
    
    // Product Details
    double? weight,
    String? breed,
    String? origin,
    String? ageGroup,
    String? feedType,
    String? certifications,
    
    // Meat-specific attributes
    String? cutType,
    String? meatGrade,
    String? processingDate,
    String? expiryDate,
    bool? isHalal,
    bool? isOrganic,
    bool? isFreshSlaughtered,
    
    // Livestock-specific attributes
    String? gender,
    int? ageInMonths,
    double? liveWeight,
    String? healthStatus,
    String? vaccinationRecord,
    
    // Pricing & Offers
    double? originalPrice,
    double? discountPercentage,
    bool? isOnSale,
    DateTime? saleEndDate,
    
    // Ratings & Reviews
    double? averageRating,
    int? totalReviews,
    int? totalSales,
    
    // Availability
    bool? isAvailable,
    String? availabilityNote,
    List<String>? availableDays,
    String? deliveryTime,
    double? minimumOrderQuantity,
    double? maximumOrderQuantity,
    
    // Location
    String? farmLocation,
    String? processingLocation,
    double? latitude,
    double? longitude,
    
    // Metadata
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? tags,
    Map<String, dynamic>? metadata,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);
}

/// Product categories in GOAT DELIVERY
@JsonEnum()
enum ProductCategory {
  @JsonValue('goat')
  goat,
  
  @JsonValue('beef')
  beef,
  
  @JsonValue('mutton')
  mutton,
  
  @JsonValue('chicken')
  chicken,
  
  @JsonValue('seafood')
  seafood,
  
  @JsonValue('pork')
  pork,
  
  @JsonValue('other')
  other,
}

/// Product types (live vs processed)
@JsonEnum()
enum ProductType {
  @JsonValue('live_animal')
  liveAnimal,
  
  @JsonValue('fresh_meat')
  freshMeat,
  
  @JsonValue('processed_meat')
  processedMeat,
  
  @JsonValue('frozen_meat')
  frozenMeat,
  
  @JsonValue('dried_meat')
  driedMeat,
}

/// Product status
@JsonEnum()
enum ProductStatus {
  @JsonValue('active')
  active,
  
  @JsonValue('inactive')
  inactive,
  
  @JsonValue('out_of_stock')
  outOfStock,
  
  @JsonValue('discontinued')
  discontinued,
  
  @JsonValue('pending_approval')
  pendingApproval,
  
  @JsonValue('rejected')
  rejected,
}

/// Extensions for Product entity
extension ProductExtensions on Product {
  /// Get formatted price with currency
  String get formattedPrice => '$currency ${price.toStringAsFixed(2)}';
  
  /// Get discounted price if on sale
  double get finalPrice {
    if (isOnSale == true && discountPercentage != null) {
      return price * (1 - discountPercentage! / 100);
    }
    return price;
  }
  
  /// Get formatted final price
  String get formattedFinalPrice => '$currency ${finalPrice.toStringAsFixed(2)}';
  
  /// Check if product is in stock
  bool get inStock => stockQuantity > 0 && status == ProductStatus.active;
  
  /// Check if product is on sale
  bool get onSale => isOnSale == true && 
                     saleEndDate != null && 
                     DateTime.now().isBefore(saleEndDate!);
  
  /// Get discount amount
  double get discountAmount => price - finalPrice;
  
  /// Get formatted discount amount
  String get formattedDiscountAmount => '$currency ${discountAmount.toStringAsFixed(2)}';
  
  /// Check if product is livestock
  bool get isLivestock => type == ProductType.liveAnimal;
  
  /// Check if product is meat
  bool get isMeat => [
    ProductType.freshMeat,
    ProductType.processedMeat,
    ProductType.frozenMeat,
    ProductType.driedMeat,
  ].contains(type);
  
  /// Get product age display
  String? get ageDisplay {
    if (ageInMonths != null) {
      if (ageInMonths! < 12) {
        return '${ageInMonths!} months';
      } else {
        final years = (ageInMonths! / 12).floor();
        final months = ageInMonths! % 12;
        if (months == 0) {
          return '$years ${years == 1 ? 'year' : 'years'}';
        } else {
          return '$years ${years == 1 ? 'year' : 'years'} $months months';
        }
      }
    }
    return ageGroup;
  }
  
  /// Get rating display
  String get ratingDisplay {
    if (averageRating == null) return 'No rating';
    return '${averageRating!.toStringAsFixed(1)} ⭐ (${totalReviews ?? 0} reviews)';
  }
  
  /// Get availability status
  String get availabilityStatus {
    if (!inStock) return 'Out of Stock';
    if (availabilityNote != null) return availabilityNote!;
    return 'Available';
  }
  
  /// Check if product can be ordered
  bool get canOrder {
    return inStock && 
           (isAvailable ?? true) && 
           status == ProductStatus.active;
  }
  
  /// Get primary image URL
  String? get primaryImageUrl {
    if (thumbnailUrl != null) return thumbnailUrl;
    if (imageUrls.isNotEmpty) return imageUrls.first;
    return null;
  }
  
  /// Get quality badges
  List<String> get qualityBadges {
    final badges = <String>[];
    if (isHalal == true) badges.add('Halal');
    if (isOrganic == true) badges.add('Organic');
    if (isFreshSlaughtered == true) badges.add('Fresh Slaughtered');
    if (certifications != null && certifications!.isNotEmpty) {
      badges.addAll(certifications!.split(',').map((e) => e.trim()));
    }
    return badges;
  }
  
  /// Get location display
  String? get locationDisplay {
    if (farmLocation != null) return farmLocation;
    if (processingLocation != null) return processingLocation;
    return null;
  }
  
  /// Check if product is expiring soon (within 3 days)
  bool get isExpiringSoon {
    if (expiryDate == null) return false;
    final expiry = DateTime.tryParse(expiryDate!);
    if (expiry == null) return false;
    final threeDaysFromNow = DateTime.now().add(const Duration(days: 3));
    return expiry.isBefore(threeDaysFromNow);
  }
  
  /// Check if product is expired
  bool get isExpired {
    if (expiryDate == null) return false;
    final expiry = DateTime.tryParse(expiryDate!);
    if (expiry == null) return false;
    return expiry.isBefore(DateTime.now());
  }
}

/// Product category extensions
extension ProductCategoryExtensions on ProductCategory {
  /// Get display name
  String get displayName {
    switch (this) {
      case ProductCategory.goat:
        return 'Goat';
      case ProductCategory.beef:
        return 'Beef';
      case ProductCategory.mutton:
        return 'Mutton';
      case ProductCategory.chicken:
        return 'Chicken';
      case ProductCategory.seafood:
        return 'Seafood';
      case ProductCategory.pork:
        return 'Pork';
      case ProductCategory.other:
        return 'Other';
    }
  }
  
  /// Get category icon
  String get icon {
    switch (this) {
      case ProductCategory.goat:
        return '🐐';
      case ProductCategory.beef:
        return '🐄';
      case ProductCategory.mutton:
        return '🐑';
      case ProductCategory.chicken:
        return '🐔';
      case ProductCategory.seafood:
        return '🐟';
      case ProductCategory.pork:
        return '🐷';
      case ProductCategory.other:
        return '🥩';
    }
  }
  
  /// Get category color
  String get colorHex {
    switch (this) {
      case ProductCategory.goat:
        return '#C4622D'; // Goat brown
      case ProductCategory.beef:
        return '#8B4513'; // Saddle brown
      case ProductCategory.mutton:
        return '#F5F5DC'; // Beige
      case ProductCategory.chicken:
        return '#FFD700'; // Gold
      case ProductCategory.seafood:
        return '#4682B4'; // Steel blue
      case ProductCategory.pork:
        return '#FFC0CB'; // Pink
      case ProductCategory.other:
        return '#808080'; // Gray
    }
  }
}

/// Product type extensions
extension ProductTypeExtensions on ProductType {
  /// Get display name
  String get displayName {
    switch (this) {
      case ProductType.liveAnimal:
        return 'Live Animal';
      case ProductType.freshMeat:
        return 'Fresh Meat';
      case ProductType.processedMeat:
        return 'Processed Meat';
      case ProductType.frozenMeat:
        return 'Frozen Meat';
      case ProductType.driedMeat:
        return 'Dried Meat';
    }
  }
  
  /// Get type icon
  String get icon {
    switch (this) {
      case ProductType.liveAnimal:
        return '🐾';
      case ProductType.freshMeat:
        return '🥩';
      case ProductType.processedMeat:
        return '🍖';
      case ProductType.frozenMeat:
        return '🧊';
      case ProductType.driedMeat:
        return '🥓';
    }
  }
}
