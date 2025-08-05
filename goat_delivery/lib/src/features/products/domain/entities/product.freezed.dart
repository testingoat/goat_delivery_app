// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Product _$ProductFromJson(Map<String, dynamic> json) {
  return _Product.fromJson(json);
}

/// @nodoc
mixin _$Product {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  ProductCategory get category => throw _privateConstructorUsedError;
  ProductType get type => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  int get stockQuantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError; // kg, piece, etc.
  String get sellerId => throw _privateConstructorUsedError;
  String get sellerName => throw _privateConstructorUsedError;
  ProductStatus get status =>
      throw _privateConstructorUsedError; // Product Images
  List<String> get imageUrls => throw _privateConstructorUsedError;
  String? get thumbnailUrl =>
      throw _privateConstructorUsedError; // Product Details
  double? get weight => throw _privateConstructorUsedError;
  String? get breed => throw _privateConstructorUsedError;
  String? get origin => throw _privateConstructorUsedError;
  String? get ageGroup => throw _privateConstructorUsedError;
  String? get feedType => throw _privateConstructorUsedError;
  String? get certifications =>
      throw _privateConstructorUsedError; // Meat-specific attributes
  String? get cutType => throw _privateConstructorUsedError;
  String? get meatGrade => throw _privateConstructorUsedError;
  String? get processingDate => throw _privateConstructorUsedError;
  String? get expiryDate => throw _privateConstructorUsedError;
  bool? get isHalal => throw _privateConstructorUsedError;
  bool? get isOrganic => throw _privateConstructorUsedError;
  bool? get isFreshSlaughtered =>
      throw _privateConstructorUsedError; // Livestock-specific attributes
  String? get gender => throw _privateConstructorUsedError;
  int? get ageInMonths => throw _privateConstructorUsedError;
  double? get liveWeight => throw _privateConstructorUsedError;
  String? get healthStatus => throw _privateConstructorUsedError;
  String? get vaccinationRecord =>
      throw _privateConstructorUsedError; // Pricing & Offers
  double? get originalPrice => throw _privateConstructorUsedError;
  double? get discountPercentage => throw _privateConstructorUsedError;
  bool? get isOnSale => throw _privateConstructorUsedError;
  DateTime? get saleEndDate =>
      throw _privateConstructorUsedError; // Ratings & Reviews
  double? get averageRating => throw _privateConstructorUsedError;
  int? get totalReviews => throw _privateConstructorUsedError;
  int? get totalSales => throw _privateConstructorUsedError; // Availability
  bool? get isAvailable => throw _privateConstructorUsedError;
  String? get availabilityNote => throw _privateConstructorUsedError;
  List<String>? get availableDays => throw _privateConstructorUsedError;
  String? get deliveryTime => throw _privateConstructorUsedError;
  double? get minimumOrderQuantity => throw _privateConstructorUsedError;
  double? get maximumOrderQuantity =>
      throw _privateConstructorUsedError; // Location
  String? get farmLocation => throw _privateConstructorUsedError;
  String? get processingLocation => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError; // Metadata
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  List<String>? get tags => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this Product to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductCopyWith<Product> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductCopyWith<$Res> {
  factory $ProductCopyWith(Product value, $Res Function(Product) then) =
      _$ProductCopyWithImpl<$Res, Product>;
  @useResult
  $Res call(
      {String id,
      String name,
      String description,
      ProductCategory category,
      ProductType type,
      double price,
      String currency,
      int stockQuantity,
      String unit,
      String sellerId,
      String sellerName,
      ProductStatus status,
      List<String> imageUrls,
      String? thumbnailUrl,
      double? weight,
      String? breed,
      String? origin,
      String? ageGroup,
      String? feedType,
      String? certifications,
      String? cutType,
      String? meatGrade,
      String? processingDate,
      String? expiryDate,
      bool? isHalal,
      bool? isOrganic,
      bool? isFreshSlaughtered,
      String? gender,
      int? ageInMonths,
      double? liveWeight,
      String? healthStatus,
      String? vaccinationRecord,
      double? originalPrice,
      double? discountPercentage,
      bool? isOnSale,
      DateTime? saleEndDate,
      double? averageRating,
      int? totalReviews,
      int? totalSales,
      bool? isAvailable,
      String? availabilityNote,
      List<String>? availableDays,
      String? deliveryTime,
      double? minimumOrderQuantity,
      double? maximumOrderQuantity,
      String? farmLocation,
      String? processingLocation,
      double? latitude,
      double? longitude,
      DateTime? createdAt,
      DateTime? updatedAt,
      List<String>? tags,
      Map<String, dynamic>? metadata});
}

/// @nodoc
class _$ProductCopyWithImpl<$Res, $Val extends Product>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? category = null,
    Object? type = null,
    Object? price = null,
    Object? currency = null,
    Object? stockQuantity = null,
    Object? unit = null,
    Object? sellerId = null,
    Object? sellerName = null,
    Object? status = null,
    Object? imageUrls = null,
    Object? thumbnailUrl = freezed,
    Object? weight = freezed,
    Object? breed = freezed,
    Object? origin = freezed,
    Object? ageGroup = freezed,
    Object? feedType = freezed,
    Object? certifications = freezed,
    Object? cutType = freezed,
    Object? meatGrade = freezed,
    Object? processingDate = freezed,
    Object? expiryDate = freezed,
    Object? isHalal = freezed,
    Object? isOrganic = freezed,
    Object? isFreshSlaughtered = freezed,
    Object? gender = freezed,
    Object? ageInMonths = freezed,
    Object? liveWeight = freezed,
    Object? healthStatus = freezed,
    Object? vaccinationRecord = freezed,
    Object? originalPrice = freezed,
    Object? discountPercentage = freezed,
    Object? isOnSale = freezed,
    Object? saleEndDate = freezed,
    Object? averageRating = freezed,
    Object? totalReviews = freezed,
    Object? totalSales = freezed,
    Object? isAvailable = freezed,
    Object? availabilityNote = freezed,
    Object? availableDays = freezed,
    Object? deliveryTime = freezed,
    Object? minimumOrderQuantity = freezed,
    Object? maximumOrderQuantity = freezed,
    Object? farmLocation = freezed,
    Object? processingLocation = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? tags = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as ProductCategory,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ProductType,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      stockQuantity: null == stockQuantity
          ? _value.stockQuantity
          : stockQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      sellerId: null == sellerId
          ? _value.sellerId
          : sellerId // ignore: cast_nullable_to_non_nullable
              as String,
      sellerName: null == sellerName
          ? _value.sellerName
          : sellerName // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as ProductStatus,
      imageUrls: null == imageUrls
          ? _value.imageUrls
          : imageUrls // ignore: cast_nullable_to_non_nullable
              as List<String>,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double?,
      breed: freezed == breed
          ? _value.breed
          : breed // ignore: cast_nullable_to_non_nullable
              as String?,
      origin: freezed == origin
          ? _value.origin
          : origin // ignore: cast_nullable_to_non_nullable
              as String?,
      ageGroup: freezed == ageGroup
          ? _value.ageGroup
          : ageGroup // ignore: cast_nullable_to_non_nullable
              as String?,
      feedType: freezed == feedType
          ? _value.feedType
          : feedType // ignore: cast_nullable_to_non_nullable
              as String?,
      certifications: freezed == certifications
          ? _value.certifications
          : certifications // ignore: cast_nullable_to_non_nullable
              as String?,
      cutType: freezed == cutType
          ? _value.cutType
          : cutType // ignore: cast_nullable_to_non_nullable
              as String?,
      meatGrade: freezed == meatGrade
          ? _value.meatGrade
          : meatGrade // ignore: cast_nullable_to_non_nullable
              as String?,
      processingDate: freezed == processingDate
          ? _value.processingDate
          : processingDate // ignore: cast_nullable_to_non_nullable
              as String?,
      expiryDate: freezed == expiryDate
          ? _value.expiryDate
          : expiryDate // ignore: cast_nullable_to_non_nullable
              as String?,
      isHalal: freezed == isHalal
          ? _value.isHalal
          : isHalal // ignore: cast_nullable_to_non_nullable
              as bool?,
      isOrganic: freezed == isOrganic
          ? _value.isOrganic
          : isOrganic // ignore: cast_nullable_to_non_nullable
              as bool?,
      isFreshSlaughtered: freezed == isFreshSlaughtered
          ? _value.isFreshSlaughtered
          : isFreshSlaughtered // ignore: cast_nullable_to_non_nullable
              as bool?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      ageInMonths: freezed == ageInMonths
          ? _value.ageInMonths
          : ageInMonths // ignore: cast_nullable_to_non_nullable
              as int?,
      liveWeight: freezed == liveWeight
          ? _value.liveWeight
          : liveWeight // ignore: cast_nullable_to_non_nullable
              as double?,
      healthStatus: freezed == healthStatus
          ? _value.healthStatus
          : healthStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      vaccinationRecord: freezed == vaccinationRecord
          ? _value.vaccinationRecord
          : vaccinationRecord // ignore: cast_nullable_to_non_nullable
              as String?,
      originalPrice: freezed == originalPrice
          ? _value.originalPrice
          : originalPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      discountPercentage: freezed == discountPercentage
          ? _value.discountPercentage
          : discountPercentage // ignore: cast_nullable_to_non_nullable
              as double?,
      isOnSale: freezed == isOnSale
          ? _value.isOnSale
          : isOnSale // ignore: cast_nullable_to_non_nullable
              as bool?,
      saleEndDate: freezed == saleEndDate
          ? _value.saleEndDate
          : saleEndDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      averageRating: freezed == averageRating
          ? _value.averageRating
          : averageRating // ignore: cast_nullable_to_non_nullable
              as double?,
      totalReviews: freezed == totalReviews
          ? _value.totalReviews
          : totalReviews // ignore: cast_nullable_to_non_nullable
              as int?,
      totalSales: freezed == totalSales
          ? _value.totalSales
          : totalSales // ignore: cast_nullable_to_non_nullable
              as int?,
      isAvailable: freezed == isAvailable
          ? _value.isAvailable
          : isAvailable // ignore: cast_nullable_to_non_nullable
              as bool?,
      availabilityNote: freezed == availabilityNote
          ? _value.availabilityNote
          : availabilityNote // ignore: cast_nullable_to_non_nullable
              as String?,
      availableDays: freezed == availableDays
          ? _value.availableDays
          : availableDays // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      deliveryTime: freezed == deliveryTime
          ? _value.deliveryTime
          : deliveryTime // ignore: cast_nullable_to_non_nullable
              as String?,
      minimumOrderQuantity: freezed == minimumOrderQuantity
          ? _value.minimumOrderQuantity
          : minimumOrderQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      maximumOrderQuantity: freezed == maximumOrderQuantity
          ? _value.maximumOrderQuantity
          : maximumOrderQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      farmLocation: freezed == farmLocation
          ? _value.farmLocation
          : farmLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      processingLocation: freezed == processingLocation
          ? _value.processingLocation
          : processingLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      tags: freezed == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductImplCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$$ProductImplCopyWith(
          _$ProductImpl value, $Res Function(_$ProductImpl) then) =
      __$$ProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String description,
      ProductCategory category,
      ProductType type,
      double price,
      String currency,
      int stockQuantity,
      String unit,
      String sellerId,
      String sellerName,
      ProductStatus status,
      List<String> imageUrls,
      String? thumbnailUrl,
      double? weight,
      String? breed,
      String? origin,
      String? ageGroup,
      String? feedType,
      String? certifications,
      String? cutType,
      String? meatGrade,
      String? processingDate,
      String? expiryDate,
      bool? isHalal,
      bool? isOrganic,
      bool? isFreshSlaughtered,
      String? gender,
      int? ageInMonths,
      double? liveWeight,
      String? healthStatus,
      String? vaccinationRecord,
      double? originalPrice,
      double? discountPercentage,
      bool? isOnSale,
      DateTime? saleEndDate,
      double? averageRating,
      int? totalReviews,
      int? totalSales,
      bool? isAvailable,
      String? availabilityNote,
      List<String>? availableDays,
      String? deliveryTime,
      double? minimumOrderQuantity,
      double? maximumOrderQuantity,
      String? farmLocation,
      String? processingLocation,
      double? latitude,
      double? longitude,
      DateTime? createdAt,
      DateTime? updatedAt,
      List<String>? tags,
      Map<String, dynamic>? metadata});
}

/// @nodoc
class __$$ProductImplCopyWithImpl<$Res>
    extends _$ProductCopyWithImpl<$Res, _$ProductImpl>
    implements _$$ProductImplCopyWith<$Res> {
  __$$ProductImplCopyWithImpl(
      _$ProductImpl _value, $Res Function(_$ProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? category = null,
    Object? type = null,
    Object? price = null,
    Object? currency = null,
    Object? stockQuantity = null,
    Object? unit = null,
    Object? sellerId = null,
    Object? sellerName = null,
    Object? status = null,
    Object? imageUrls = null,
    Object? thumbnailUrl = freezed,
    Object? weight = freezed,
    Object? breed = freezed,
    Object? origin = freezed,
    Object? ageGroup = freezed,
    Object? feedType = freezed,
    Object? certifications = freezed,
    Object? cutType = freezed,
    Object? meatGrade = freezed,
    Object? processingDate = freezed,
    Object? expiryDate = freezed,
    Object? isHalal = freezed,
    Object? isOrganic = freezed,
    Object? isFreshSlaughtered = freezed,
    Object? gender = freezed,
    Object? ageInMonths = freezed,
    Object? liveWeight = freezed,
    Object? healthStatus = freezed,
    Object? vaccinationRecord = freezed,
    Object? originalPrice = freezed,
    Object? discountPercentage = freezed,
    Object? isOnSale = freezed,
    Object? saleEndDate = freezed,
    Object? averageRating = freezed,
    Object? totalReviews = freezed,
    Object? totalSales = freezed,
    Object? isAvailable = freezed,
    Object? availabilityNote = freezed,
    Object? availableDays = freezed,
    Object? deliveryTime = freezed,
    Object? minimumOrderQuantity = freezed,
    Object? maximumOrderQuantity = freezed,
    Object? farmLocation = freezed,
    Object? processingLocation = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? tags = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_$ProductImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as ProductCategory,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ProductType,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      stockQuantity: null == stockQuantity
          ? _value.stockQuantity
          : stockQuantity // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      sellerId: null == sellerId
          ? _value.sellerId
          : sellerId // ignore: cast_nullable_to_non_nullable
              as String,
      sellerName: null == sellerName
          ? _value.sellerName
          : sellerName // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as ProductStatus,
      imageUrls: null == imageUrls
          ? _value._imageUrls
          : imageUrls // ignore: cast_nullable_to_non_nullable
              as List<String>,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double?,
      breed: freezed == breed
          ? _value.breed
          : breed // ignore: cast_nullable_to_non_nullable
              as String?,
      origin: freezed == origin
          ? _value.origin
          : origin // ignore: cast_nullable_to_non_nullable
              as String?,
      ageGroup: freezed == ageGroup
          ? _value.ageGroup
          : ageGroup // ignore: cast_nullable_to_non_nullable
              as String?,
      feedType: freezed == feedType
          ? _value.feedType
          : feedType // ignore: cast_nullable_to_non_nullable
              as String?,
      certifications: freezed == certifications
          ? _value.certifications
          : certifications // ignore: cast_nullable_to_non_nullable
              as String?,
      cutType: freezed == cutType
          ? _value.cutType
          : cutType // ignore: cast_nullable_to_non_nullable
              as String?,
      meatGrade: freezed == meatGrade
          ? _value.meatGrade
          : meatGrade // ignore: cast_nullable_to_non_nullable
              as String?,
      processingDate: freezed == processingDate
          ? _value.processingDate
          : processingDate // ignore: cast_nullable_to_non_nullable
              as String?,
      expiryDate: freezed == expiryDate
          ? _value.expiryDate
          : expiryDate // ignore: cast_nullable_to_non_nullable
              as String?,
      isHalal: freezed == isHalal
          ? _value.isHalal
          : isHalal // ignore: cast_nullable_to_non_nullable
              as bool?,
      isOrganic: freezed == isOrganic
          ? _value.isOrganic
          : isOrganic // ignore: cast_nullable_to_non_nullable
              as bool?,
      isFreshSlaughtered: freezed == isFreshSlaughtered
          ? _value.isFreshSlaughtered
          : isFreshSlaughtered // ignore: cast_nullable_to_non_nullable
              as bool?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      ageInMonths: freezed == ageInMonths
          ? _value.ageInMonths
          : ageInMonths // ignore: cast_nullable_to_non_nullable
              as int?,
      liveWeight: freezed == liveWeight
          ? _value.liveWeight
          : liveWeight // ignore: cast_nullable_to_non_nullable
              as double?,
      healthStatus: freezed == healthStatus
          ? _value.healthStatus
          : healthStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      vaccinationRecord: freezed == vaccinationRecord
          ? _value.vaccinationRecord
          : vaccinationRecord // ignore: cast_nullable_to_non_nullable
              as String?,
      originalPrice: freezed == originalPrice
          ? _value.originalPrice
          : originalPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      discountPercentage: freezed == discountPercentage
          ? _value.discountPercentage
          : discountPercentage // ignore: cast_nullable_to_non_nullable
              as double?,
      isOnSale: freezed == isOnSale
          ? _value.isOnSale
          : isOnSale // ignore: cast_nullable_to_non_nullable
              as bool?,
      saleEndDate: freezed == saleEndDate
          ? _value.saleEndDate
          : saleEndDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      averageRating: freezed == averageRating
          ? _value.averageRating
          : averageRating // ignore: cast_nullable_to_non_nullable
              as double?,
      totalReviews: freezed == totalReviews
          ? _value.totalReviews
          : totalReviews // ignore: cast_nullable_to_non_nullable
              as int?,
      totalSales: freezed == totalSales
          ? _value.totalSales
          : totalSales // ignore: cast_nullable_to_non_nullable
              as int?,
      isAvailable: freezed == isAvailable
          ? _value.isAvailable
          : isAvailable // ignore: cast_nullable_to_non_nullable
              as bool?,
      availabilityNote: freezed == availabilityNote
          ? _value.availabilityNote
          : availabilityNote // ignore: cast_nullable_to_non_nullable
              as String?,
      availableDays: freezed == availableDays
          ? _value._availableDays
          : availableDays // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      deliveryTime: freezed == deliveryTime
          ? _value.deliveryTime
          : deliveryTime // ignore: cast_nullable_to_non_nullable
              as String?,
      minimumOrderQuantity: freezed == minimumOrderQuantity
          ? _value.minimumOrderQuantity
          : minimumOrderQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      maximumOrderQuantity: freezed == maximumOrderQuantity
          ? _value.maximumOrderQuantity
          : maximumOrderQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      farmLocation: freezed == farmLocation
          ? _value.farmLocation
          : farmLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      processingLocation: freezed == processingLocation
          ? _value.processingLocation
          : processingLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      tags: freezed == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductImpl implements _Product {
  const _$ProductImpl(
      {required this.id,
      required this.name,
      required this.description,
      required this.category,
      required this.type,
      required this.price,
      required this.currency,
      required this.stockQuantity,
      required this.unit,
      required this.sellerId,
      required this.sellerName,
      required this.status,
      required final List<String> imageUrls,
      this.thumbnailUrl,
      this.weight,
      this.breed,
      this.origin,
      this.ageGroup,
      this.feedType,
      this.certifications,
      this.cutType,
      this.meatGrade,
      this.processingDate,
      this.expiryDate,
      this.isHalal,
      this.isOrganic,
      this.isFreshSlaughtered,
      this.gender,
      this.ageInMonths,
      this.liveWeight,
      this.healthStatus,
      this.vaccinationRecord,
      this.originalPrice,
      this.discountPercentage,
      this.isOnSale,
      this.saleEndDate,
      this.averageRating,
      this.totalReviews,
      this.totalSales,
      this.isAvailable,
      this.availabilityNote,
      final List<String>? availableDays,
      this.deliveryTime,
      this.minimumOrderQuantity,
      this.maximumOrderQuantity,
      this.farmLocation,
      this.processingLocation,
      this.latitude,
      this.longitude,
      this.createdAt,
      this.updatedAt,
      final List<String>? tags,
      final Map<String, dynamic>? metadata})
      : _imageUrls = imageUrls,
        _availableDays = availableDays,
        _tags = tags,
        _metadata = metadata;

  factory _$ProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  @override
  final ProductCategory category;
  @override
  final ProductType type;
  @override
  final double price;
  @override
  final String currency;
  @override
  final int stockQuantity;
  @override
  final String unit;
// kg, piece, etc.
  @override
  final String sellerId;
  @override
  final String sellerName;
  @override
  final ProductStatus status;
// Product Images
  final List<String> _imageUrls;
// Product Images
  @override
  List<String> get imageUrls {
    if (_imageUrls is EqualUnmodifiableListView) return _imageUrls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_imageUrls);
  }

  @override
  final String? thumbnailUrl;
// Product Details
  @override
  final double? weight;
  @override
  final String? breed;
  @override
  final String? origin;
  @override
  final String? ageGroup;
  @override
  final String? feedType;
  @override
  final String? certifications;
// Meat-specific attributes
  @override
  final String? cutType;
  @override
  final String? meatGrade;
  @override
  final String? processingDate;
  @override
  final String? expiryDate;
  @override
  final bool? isHalal;
  @override
  final bool? isOrganic;
  @override
  final bool? isFreshSlaughtered;
// Livestock-specific attributes
  @override
  final String? gender;
  @override
  final int? ageInMonths;
  @override
  final double? liveWeight;
  @override
  final String? healthStatus;
  @override
  final String? vaccinationRecord;
// Pricing & Offers
  @override
  final double? originalPrice;
  @override
  final double? discountPercentage;
  @override
  final bool? isOnSale;
  @override
  final DateTime? saleEndDate;
// Ratings & Reviews
  @override
  final double? averageRating;
  @override
  final int? totalReviews;
  @override
  final int? totalSales;
// Availability
  @override
  final bool? isAvailable;
  @override
  final String? availabilityNote;
  final List<String>? _availableDays;
  @override
  List<String>? get availableDays {
    final value = _availableDays;
    if (value == null) return null;
    if (_availableDays is EqualUnmodifiableListView) return _availableDays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? deliveryTime;
  @override
  final double? minimumOrderQuantity;
  @override
  final double? maximumOrderQuantity;
// Location
  @override
  final String? farmLocation;
  @override
  final String? processingLocation;
  @override
  final double? latitude;
  @override
  final double? longitude;
// Metadata
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  final List<String>? _tags;
  @override
  List<String>? get tags {
    final value = _tags;
    if (value == null) return null;
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, description: $description, category: $category, type: $type, price: $price, currency: $currency, stockQuantity: $stockQuantity, unit: $unit, sellerId: $sellerId, sellerName: $sellerName, status: $status, imageUrls: $imageUrls, thumbnailUrl: $thumbnailUrl, weight: $weight, breed: $breed, origin: $origin, ageGroup: $ageGroup, feedType: $feedType, certifications: $certifications, cutType: $cutType, meatGrade: $meatGrade, processingDate: $processingDate, expiryDate: $expiryDate, isHalal: $isHalal, isOrganic: $isOrganic, isFreshSlaughtered: $isFreshSlaughtered, gender: $gender, ageInMonths: $ageInMonths, liveWeight: $liveWeight, healthStatus: $healthStatus, vaccinationRecord: $vaccinationRecord, originalPrice: $originalPrice, discountPercentage: $discountPercentage, isOnSale: $isOnSale, saleEndDate: $saleEndDate, averageRating: $averageRating, totalReviews: $totalReviews, totalSales: $totalSales, isAvailable: $isAvailable, availabilityNote: $availabilityNote, availableDays: $availableDays, deliveryTime: $deliveryTime, minimumOrderQuantity: $minimumOrderQuantity, maximumOrderQuantity: $maximumOrderQuantity, farmLocation: $farmLocation, processingLocation: $processingLocation, latitude: $latitude, longitude: $longitude, createdAt: $createdAt, updatedAt: $updatedAt, tags: $tags, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.stockQuantity, stockQuantity) ||
                other.stockQuantity == stockQuantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.sellerId, sellerId) ||
                other.sellerId == sellerId) &&
            (identical(other.sellerName, sellerName) ||
                other.sellerName == sellerName) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._imageUrls, _imageUrls) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.breed, breed) || other.breed == breed) &&
            (identical(other.origin, origin) || other.origin == origin) &&
            (identical(other.ageGroup, ageGroup) ||
                other.ageGroup == ageGroup) &&
            (identical(other.feedType, feedType) ||
                other.feedType == feedType) &&
            (identical(other.certifications, certifications) ||
                other.certifications == certifications) &&
            (identical(other.cutType, cutType) || other.cutType == cutType) &&
            (identical(other.meatGrade, meatGrade) ||
                other.meatGrade == meatGrade) &&
            (identical(other.processingDate, processingDate) ||
                other.processingDate == processingDate) &&
            (identical(other.expiryDate, expiryDate) ||
                other.expiryDate == expiryDate) &&
            (identical(other.isHalal, isHalal) || other.isHalal == isHalal) &&
            (identical(other.isOrganic, isOrganic) ||
                other.isOrganic == isOrganic) &&
            (identical(other.isFreshSlaughtered, isFreshSlaughtered) ||
                other.isFreshSlaughtered == isFreshSlaughtered) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.ageInMonths, ageInMonths) ||
                other.ageInMonths == ageInMonths) &&
            (identical(other.liveWeight, liveWeight) ||
                other.liveWeight == liveWeight) &&
            (identical(other.healthStatus, healthStatus) ||
                other.healthStatus == healthStatus) &&
            (identical(other.vaccinationRecord, vaccinationRecord) ||
                other.vaccinationRecord == vaccinationRecord) &&
            (identical(other.originalPrice, originalPrice) ||
                other.originalPrice == originalPrice) &&
            (identical(other.discountPercentage, discountPercentage) ||
                other.discountPercentage == discountPercentage) &&
            (identical(other.isOnSale, isOnSale) ||
                other.isOnSale == isOnSale) &&
            (identical(other.saleEndDate, saleEndDate) ||
                other.saleEndDate == saleEndDate) &&
            (identical(other.averageRating, averageRating) ||
                other.averageRating == averageRating) &&
            (identical(other.totalReviews, totalReviews) ||
                other.totalReviews == totalReviews) &&
            (identical(other.totalSales, totalSales) ||
                other.totalSales == totalSales) &&
            (identical(other.isAvailable, isAvailable) ||
                other.isAvailable == isAvailable) &&
            (identical(other.availabilityNote, availabilityNote) ||
                other.availabilityNote == availabilityNote) &&
            const DeepCollectionEquality()
                .equals(other._availableDays, _availableDays) &&
            (identical(other.deliveryTime, deliveryTime) ||
                other.deliveryTime == deliveryTime) &&
            (identical(other.minimumOrderQuantity, minimumOrderQuantity) ||
                other.minimumOrderQuantity == minimumOrderQuantity) &&
            (identical(other.maximumOrderQuantity, maximumOrderQuantity) ||
                other.maximumOrderQuantity == maximumOrderQuantity) &&
            (identical(other.farmLocation, farmLocation) ||
                other.farmLocation == farmLocation) &&
            (identical(other.processingLocation, processingLocation) ||
                other.processingLocation == processingLocation) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        name,
        description,
        category,
        type,
        price,
        currency,
        stockQuantity,
        unit,
        sellerId,
        sellerName,
        status,
        const DeepCollectionEquality().hash(_imageUrls),
        thumbnailUrl,
        weight,
        breed,
        origin,
        ageGroup,
        feedType,
        certifications,
        cutType,
        meatGrade,
        processingDate,
        expiryDate,
        isHalal,
        isOrganic,
        isFreshSlaughtered,
        gender,
        ageInMonths,
        liveWeight,
        healthStatus,
        vaccinationRecord,
        originalPrice,
        discountPercentage,
        isOnSale,
        saleEndDate,
        averageRating,
        totalReviews,
        totalSales,
        isAvailable,
        availabilityNote,
        const DeepCollectionEquality().hash(_availableDays),
        deliveryTime,
        minimumOrderQuantity,
        maximumOrderQuantity,
        farmLocation,
        processingLocation,
        latitude,
        longitude,
        createdAt,
        updatedAt,
        const DeepCollectionEquality().hash(_tags),
        const DeepCollectionEquality().hash(_metadata)
      ]);

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductImplCopyWith<_$ProductImpl> get copyWith =>
      __$$ProductImplCopyWithImpl<_$ProductImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductImplToJson(
      this,
    );
  }
}

abstract class _Product implements Product {
  const factory _Product(
      {required final String id,
      required final String name,
      required final String description,
      required final ProductCategory category,
      required final ProductType type,
      required final double price,
      required final String currency,
      required final int stockQuantity,
      required final String unit,
      required final String sellerId,
      required final String sellerName,
      required final ProductStatus status,
      required final List<String> imageUrls,
      final String? thumbnailUrl,
      final double? weight,
      final String? breed,
      final String? origin,
      final String? ageGroup,
      final String? feedType,
      final String? certifications,
      final String? cutType,
      final String? meatGrade,
      final String? processingDate,
      final String? expiryDate,
      final bool? isHalal,
      final bool? isOrganic,
      final bool? isFreshSlaughtered,
      final String? gender,
      final int? ageInMonths,
      final double? liveWeight,
      final String? healthStatus,
      final String? vaccinationRecord,
      final double? originalPrice,
      final double? discountPercentage,
      final bool? isOnSale,
      final DateTime? saleEndDate,
      final double? averageRating,
      final int? totalReviews,
      final int? totalSales,
      final bool? isAvailable,
      final String? availabilityNote,
      final List<String>? availableDays,
      final String? deliveryTime,
      final double? minimumOrderQuantity,
      final double? maximumOrderQuantity,
      final String? farmLocation,
      final String? processingLocation,
      final double? latitude,
      final double? longitude,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      final List<String>? tags,
      final Map<String, dynamic>? metadata}) = _$ProductImpl;

  factory _Product.fromJson(Map<String, dynamic> json) = _$ProductImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  ProductCategory get category;
  @override
  ProductType get type;
  @override
  double get price;
  @override
  String get currency;
  @override
  int get stockQuantity;
  @override
  String get unit; // kg, piece, etc.
  @override
  String get sellerId;
  @override
  String get sellerName;
  @override
  ProductStatus get status; // Product Images
  @override
  List<String> get imageUrls;
  @override
  String? get thumbnailUrl; // Product Details
  @override
  double? get weight;
  @override
  String? get breed;
  @override
  String? get origin;
  @override
  String? get ageGroup;
  @override
  String? get feedType;
  @override
  String? get certifications; // Meat-specific attributes
  @override
  String? get cutType;
  @override
  String? get meatGrade;
  @override
  String? get processingDate;
  @override
  String? get expiryDate;
  @override
  bool? get isHalal;
  @override
  bool? get isOrganic;
  @override
  bool? get isFreshSlaughtered; // Livestock-specific attributes
  @override
  String? get gender;
  @override
  int? get ageInMonths;
  @override
  double? get liveWeight;
  @override
  String? get healthStatus;
  @override
  String? get vaccinationRecord; // Pricing & Offers
  @override
  double? get originalPrice;
  @override
  double? get discountPercentage;
  @override
  bool? get isOnSale;
  @override
  DateTime? get saleEndDate; // Ratings & Reviews
  @override
  double? get averageRating;
  @override
  int? get totalReviews;
  @override
  int? get totalSales; // Availability
  @override
  bool? get isAvailable;
  @override
  String? get availabilityNote;
  @override
  List<String>? get availableDays;
  @override
  String? get deliveryTime;
  @override
  double? get minimumOrderQuantity;
  @override
  double? get maximumOrderQuantity; // Location
  @override
  String? get farmLocation;
  @override
  String? get processingLocation;
  @override
  double? get latitude;
  @override
  double? get longitude; // Metadata
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  List<String>? get tags;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductImplCopyWith<_$ProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
