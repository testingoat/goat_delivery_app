// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delivery.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Delivery _$DeliveryFromJson(Map<String, dynamic> json) {
  return _Delivery.fromJson(json);
}

/// @nodoc
mixin _$Delivery {
  String get id => throw _privateConstructorUsedError;
  String get orderId => throw _privateConstructorUsedError;
  String get driverId => throw _privateConstructorUsedError;
  String get customerId => throw _privateConstructorUsedError;
  DeliveryStatus get status => throw _privateConstructorUsedError;
  DeliveryAddress get pickupAddress => throw _privateConstructorUsedError;
  DeliveryAddress get deliveryAddress => throw _privateConstructorUsedError;
  DateTime get assignedAt => throw _privateConstructorUsedError; // Timing
  DateTime? get estimatedPickupTime => throw _privateConstructorUsedError;
  DateTime? get actualPickupTime => throw _privateConstructorUsedError;
  DateTime? get estimatedDeliveryTime => throw _privateConstructorUsedError;
  DateTime? get actualDeliveryTime =>
      throw _privateConstructorUsedError; // Route & Navigation
  List<RoutePoint>? get route => throw _privateConstructorUsedError;
  double? get totalDistance => throw _privateConstructorUsedError;
  int? get estimatedDuration =>
      throw _privateConstructorUsedError; // in minutes
  String? get navigationInstructions =>
      throw _privateConstructorUsedError; // Current Location
  LocationPoint? get currentLocation => throw _privateConstructorUsedError;
  DateTime? get lastLocationUpdate =>
      throw _privateConstructorUsedError; // Delivery Details
  List<DeliveryItem> get items => throw _privateConstructorUsedError;
  double? get totalWeight => throw _privateConstructorUsedError;
  String? get specialInstructions => throw _privateConstructorUsedError;
  String? get deliveryNotes => throw _privateConstructorUsedError; // Payment
  PaymentMethod get paymentMethod => throw _privateConstructorUsedError;
  double? get cashToCollect => throw _privateConstructorUsedError;
  bool? get paymentCollected =>
      throw _privateConstructorUsedError; // Photos & Proof
  List<String>? get pickupPhotos => throw _privateConstructorUsedError;
  List<String>? get deliveryPhotos => throw _privateConstructorUsedError;
  String? get customerSignature => throw _privateConstructorUsedError;
  String? get deliveryProofNote =>
      throw _privateConstructorUsedError; // Communication
  List<DeliveryMessage>? get messages => throw _privateConstructorUsedError;
  DateTime? get lastCustomerContact =>
      throw _privateConstructorUsedError; // Ratings & Feedback
  double? get customerRating => throw _privateConstructorUsedError;
  String? get customerFeedback => throw _privateConstructorUsedError;
  double? get driverSelfRating => throw _privateConstructorUsedError;
  String? get driverNotes =>
      throw _privateConstructorUsedError; // Issues & Support
  List<DeliveryIssue>? get issues => throw _privateConstructorUsedError;
  bool? get needsSupport => throw _privateConstructorUsedError;
  String? get supportNotes => throw _privateConstructorUsedError; // Earnings
  double? get deliveryFee => throw _privateConstructorUsedError;
  double? get driverEarnings => throw _privateConstructorUsedError;
  double? get tips => throw _privateConstructorUsedError; // Metadata
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this Delivery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeliveryCopyWith<Delivery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryCopyWith<$Res> {
  factory $DeliveryCopyWith(Delivery value, $Res Function(Delivery) then) =
      _$DeliveryCopyWithImpl<$Res, Delivery>;
  @useResult
  $Res call(
      {String id,
      String orderId,
      String driverId,
      String customerId,
      DeliveryStatus status,
      DeliveryAddress pickupAddress,
      DeliveryAddress deliveryAddress,
      DateTime assignedAt,
      DateTime? estimatedPickupTime,
      DateTime? actualPickupTime,
      DateTime? estimatedDeliveryTime,
      DateTime? actualDeliveryTime,
      List<RoutePoint>? route,
      double? totalDistance,
      int? estimatedDuration,
      String? navigationInstructions,
      LocationPoint? currentLocation,
      DateTime? lastLocationUpdate,
      List<DeliveryItem> items,
      double? totalWeight,
      String? specialInstructions,
      String? deliveryNotes,
      PaymentMethod paymentMethod,
      double? cashToCollect,
      bool? paymentCollected,
      List<String>? pickupPhotos,
      List<String>? deliveryPhotos,
      String? customerSignature,
      String? deliveryProofNote,
      List<DeliveryMessage>? messages,
      DateTime? lastCustomerContact,
      double? customerRating,
      String? customerFeedback,
      double? driverSelfRating,
      String? driverNotes,
      List<DeliveryIssue>? issues,
      bool? needsSupport,
      String? supportNotes,
      double? deliveryFee,
      double? driverEarnings,
      double? tips,
      DateTime? updatedAt,
      Map<String, dynamic>? metadata});

  $DeliveryAddressCopyWith<$Res> get pickupAddress;
  $DeliveryAddressCopyWith<$Res> get deliveryAddress;
  $LocationPointCopyWith<$Res>? get currentLocation;
}

/// @nodoc
class _$DeliveryCopyWithImpl<$Res, $Val extends Delivery>
    implements $DeliveryCopyWith<$Res> {
  _$DeliveryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? driverId = null,
    Object? customerId = null,
    Object? status = null,
    Object? pickupAddress = null,
    Object? deliveryAddress = null,
    Object? assignedAt = null,
    Object? estimatedPickupTime = freezed,
    Object? actualPickupTime = freezed,
    Object? estimatedDeliveryTime = freezed,
    Object? actualDeliveryTime = freezed,
    Object? route = freezed,
    Object? totalDistance = freezed,
    Object? estimatedDuration = freezed,
    Object? navigationInstructions = freezed,
    Object? currentLocation = freezed,
    Object? lastLocationUpdate = freezed,
    Object? items = null,
    Object? totalWeight = freezed,
    Object? specialInstructions = freezed,
    Object? deliveryNotes = freezed,
    Object? paymentMethod = null,
    Object? cashToCollect = freezed,
    Object? paymentCollected = freezed,
    Object? pickupPhotos = freezed,
    Object? deliveryPhotos = freezed,
    Object? customerSignature = freezed,
    Object? deliveryProofNote = freezed,
    Object? messages = freezed,
    Object? lastCustomerContact = freezed,
    Object? customerRating = freezed,
    Object? customerFeedback = freezed,
    Object? driverSelfRating = freezed,
    Object? driverNotes = freezed,
    Object? issues = freezed,
    Object? needsSupport = freezed,
    Object? supportNotes = freezed,
    Object? deliveryFee = freezed,
    Object? driverEarnings = freezed,
    Object? tips = freezed,
    Object? updatedAt = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: null == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as DeliveryStatus,
      pickupAddress: null == pickupAddress
          ? _value.pickupAddress
          : pickupAddress // ignore: cast_nullable_to_non_nullable
              as DeliveryAddress,
      deliveryAddress: null == deliveryAddress
          ? _value.deliveryAddress
          : deliveryAddress // ignore: cast_nullable_to_non_nullable
              as DeliveryAddress,
      assignedAt: null == assignedAt
          ? _value.assignedAt
          : assignedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      estimatedPickupTime: freezed == estimatedPickupTime
          ? _value.estimatedPickupTime
          : estimatedPickupTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      actualPickupTime: freezed == actualPickupTime
          ? _value.actualPickupTime
          : actualPickupTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      estimatedDeliveryTime: freezed == estimatedDeliveryTime
          ? _value.estimatedDeliveryTime
          : estimatedDeliveryTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      actualDeliveryTime: freezed == actualDeliveryTime
          ? _value.actualDeliveryTime
          : actualDeliveryTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      route: freezed == route
          ? _value.route
          : route // ignore: cast_nullable_to_non_nullable
              as List<RoutePoint>?,
      totalDistance: freezed == totalDistance
          ? _value.totalDistance
          : totalDistance // ignore: cast_nullable_to_non_nullable
              as double?,
      estimatedDuration: freezed == estimatedDuration
          ? _value.estimatedDuration
          : estimatedDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      navigationInstructions: freezed == navigationInstructions
          ? _value.navigationInstructions
          : navigationInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      currentLocation: freezed == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as LocationPoint?,
      lastLocationUpdate: freezed == lastLocationUpdate
          ? _value.lastLocationUpdate
          : lastLocationUpdate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<DeliveryItem>,
      totalWeight: freezed == totalWeight
          ? _value.totalWeight
          : totalWeight // ignore: cast_nullable_to_non_nullable
              as double?,
      specialInstructions: freezed == specialInstructions
          ? _value.specialInstructions
          : specialInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryNotes: freezed == deliveryNotes
          ? _value.deliveryNotes
          : deliveryNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod,
      cashToCollect: freezed == cashToCollect
          ? _value.cashToCollect
          : cashToCollect // ignore: cast_nullable_to_non_nullable
              as double?,
      paymentCollected: freezed == paymentCollected
          ? _value.paymentCollected
          : paymentCollected // ignore: cast_nullable_to_non_nullable
              as bool?,
      pickupPhotos: freezed == pickupPhotos
          ? _value.pickupPhotos
          : pickupPhotos // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      deliveryPhotos: freezed == deliveryPhotos
          ? _value.deliveryPhotos
          : deliveryPhotos // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      customerSignature: freezed == customerSignature
          ? _value.customerSignature
          : customerSignature // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryProofNote: freezed == deliveryProofNote
          ? _value.deliveryProofNote
          : deliveryProofNote // ignore: cast_nullable_to_non_nullable
              as String?,
      messages: freezed == messages
          ? _value.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<DeliveryMessage>?,
      lastCustomerContact: freezed == lastCustomerContact
          ? _value.lastCustomerContact
          : lastCustomerContact // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      customerRating: freezed == customerRating
          ? _value.customerRating
          : customerRating // ignore: cast_nullable_to_non_nullable
              as double?,
      customerFeedback: freezed == customerFeedback
          ? _value.customerFeedback
          : customerFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      driverSelfRating: freezed == driverSelfRating
          ? _value.driverSelfRating
          : driverSelfRating // ignore: cast_nullable_to_non_nullable
              as double?,
      driverNotes: freezed == driverNotes
          ? _value.driverNotes
          : driverNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      issues: freezed == issues
          ? _value.issues
          : issues // ignore: cast_nullable_to_non_nullable
              as List<DeliveryIssue>?,
      needsSupport: freezed == needsSupport
          ? _value.needsSupport
          : needsSupport // ignore: cast_nullable_to_non_nullable
              as bool?,
      supportNotes: freezed == supportNotes
          ? _value.supportNotes
          : supportNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryFee: freezed == deliveryFee
          ? _value.deliveryFee
          : deliveryFee // ignore: cast_nullable_to_non_nullable
              as double?,
      driverEarnings: freezed == driverEarnings
          ? _value.driverEarnings
          : driverEarnings // ignore: cast_nullable_to_non_nullable
              as double?,
      tips: freezed == tips
          ? _value.tips
          : tips // ignore: cast_nullable_to_non_nullable
              as double?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeliveryAddressCopyWith<$Res> get pickupAddress {
    return $DeliveryAddressCopyWith<$Res>(_value.pickupAddress, (value) {
      return _then(_value.copyWith(pickupAddress: value) as $Val);
    });
  }

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeliveryAddressCopyWith<$Res> get deliveryAddress {
    return $DeliveryAddressCopyWith<$Res>(_value.deliveryAddress, (value) {
      return _then(_value.copyWith(deliveryAddress: value) as $Val);
    });
  }

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationPointCopyWith<$Res>? get currentLocation {
    if (_value.currentLocation == null) {
      return null;
    }

    return $LocationPointCopyWith<$Res>(_value.currentLocation!, (value) {
      return _then(_value.copyWith(currentLocation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DeliveryImplCopyWith<$Res>
    implements $DeliveryCopyWith<$Res> {
  factory _$$DeliveryImplCopyWith(
          _$DeliveryImpl value, $Res Function(_$DeliveryImpl) then) =
      __$$DeliveryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String orderId,
      String driverId,
      String customerId,
      DeliveryStatus status,
      DeliveryAddress pickupAddress,
      DeliveryAddress deliveryAddress,
      DateTime assignedAt,
      DateTime? estimatedPickupTime,
      DateTime? actualPickupTime,
      DateTime? estimatedDeliveryTime,
      DateTime? actualDeliveryTime,
      List<RoutePoint>? route,
      double? totalDistance,
      int? estimatedDuration,
      String? navigationInstructions,
      LocationPoint? currentLocation,
      DateTime? lastLocationUpdate,
      List<DeliveryItem> items,
      double? totalWeight,
      String? specialInstructions,
      String? deliveryNotes,
      PaymentMethod paymentMethod,
      double? cashToCollect,
      bool? paymentCollected,
      List<String>? pickupPhotos,
      List<String>? deliveryPhotos,
      String? customerSignature,
      String? deliveryProofNote,
      List<DeliveryMessage>? messages,
      DateTime? lastCustomerContact,
      double? customerRating,
      String? customerFeedback,
      double? driverSelfRating,
      String? driverNotes,
      List<DeliveryIssue>? issues,
      bool? needsSupport,
      String? supportNotes,
      double? deliveryFee,
      double? driverEarnings,
      double? tips,
      DateTime? updatedAt,
      Map<String, dynamic>? metadata});

  @override
  $DeliveryAddressCopyWith<$Res> get pickupAddress;
  @override
  $DeliveryAddressCopyWith<$Res> get deliveryAddress;
  @override
  $LocationPointCopyWith<$Res>? get currentLocation;
}

/// @nodoc
class __$$DeliveryImplCopyWithImpl<$Res>
    extends _$DeliveryCopyWithImpl<$Res, _$DeliveryImpl>
    implements _$$DeliveryImplCopyWith<$Res> {
  __$$DeliveryImplCopyWithImpl(
      _$DeliveryImpl _value, $Res Function(_$DeliveryImpl) _then)
      : super(_value, _then);

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? driverId = null,
    Object? customerId = null,
    Object? status = null,
    Object? pickupAddress = null,
    Object? deliveryAddress = null,
    Object? assignedAt = null,
    Object? estimatedPickupTime = freezed,
    Object? actualPickupTime = freezed,
    Object? estimatedDeliveryTime = freezed,
    Object? actualDeliveryTime = freezed,
    Object? route = freezed,
    Object? totalDistance = freezed,
    Object? estimatedDuration = freezed,
    Object? navigationInstructions = freezed,
    Object? currentLocation = freezed,
    Object? lastLocationUpdate = freezed,
    Object? items = null,
    Object? totalWeight = freezed,
    Object? specialInstructions = freezed,
    Object? deliveryNotes = freezed,
    Object? paymentMethod = null,
    Object? cashToCollect = freezed,
    Object? paymentCollected = freezed,
    Object? pickupPhotos = freezed,
    Object? deliveryPhotos = freezed,
    Object? customerSignature = freezed,
    Object? deliveryProofNote = freezed,
    Object? messages = freezed,
    Object? lastCustomerContact = freezed,
    Object? customerRating = freezed,
    Object? customerFeedback = freezed,
    Object? driverSelfRating = freezed,
    Object? driverNotes = freezed,
    Object? issues = freezed,
    Object? needsSupport = freezed,
    Object? supportNotes = freezed,
    Object? deliveryFee = freezed,
    Object? driverEarnings = freezed,
    Object? tips = freezed,
    Object? updatedAt = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_$DeliveryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: null == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as DeliveryStatus,
      pickupAddress: null == pickupAddress
          ? _value.pickupAddress
          : pickupAddress // ignore: cast_nullable_to_non_nullable
              as DeliveryAddress,
      deliveryAddress: null == deliveryAddress
          ? _value.deliveryAddress
          : deliveryAddress // ignore: cast_nullable_to_non_nullable
              as DeliveryAddress,
      assignedAt: null == assignedAt
          ? _value.assignedAt
          : assignedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      estimatedPickupTime: freezed == estimatedPickupTime
          ? _value.estimatedPickupTime
          : estimatedPickupTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      actualPickupTime: freezed == actualPickupTime
          ? _value.actualPickupTime
          : actualPickupTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      estimatedDeliveryTime: freezed == estimatedDeliveryTime
          ? _value.estimatedDeliveryTime
          : estimatedDeliveryTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      actualDeliveryTime: freezed == actualDeliveryTime
          ? _value.actualDeliveryTime
          : actualDeliveryTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      route: freezed == route
          ? _value._route
          : route // ignore: cast_nullable_to_non_nullable
              as List<RoutePoint>?,
      totalDistance: freezed == totalDistance
          ? _value.totalDistance
          : totalDistance // ignore: cast_nullable_to_non_nullable
              as double?,
      estimatedDuration: freezed == estimatedDuration
          ? _value.estimatedDuration
          : estimatedDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      navigationInstructions: freezed == navigationInstructions
          ? _value.navigationInstructions
          : navigationInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      currentLocation: freezed == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as LocationPoint?,
      lastLocationUpdate: freezed == lastLocationUpdate
          ? _value.lastLocationUpdate
          : lastLocationUpdate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<DeliveryItem>,
      totalWeight: freezed == totalWeight
          ? _value.totalWeight
          : totalWeight // ignore: cast_nullable_to_non_nullable
              as double?,
      specialInstructions: freezed == specialInstructions
          ? _value.specialInstructions
          : specialInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryNotes: freezed == deliveryNotes
          ? _value.deliveryNotes
          : deliveryNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as PaymentMethod,
      cashToCollect: freezed == cashToCollect
          ? _value.cashToCollect
          : cashToCollect // ignore: cast_nullable_to_non_nullable
              as double?,
      paymentCollected: freezed == paymentCollected
          ? _value.paymentCollected
          : paymentCollected // ignore: cast_nullable_to_non_nullable
              as bool?,
      pickupPhotos: freezed == pickupPhotos
          ? _value._pickupPhotos
          : pickupPhotos // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      deliveryPhotos: freezed == deliveryPhotos
          ? _value._deliveryPhotos
          : deliveryPhotos // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      customerSignature: freezed == customerSignature
          ? _value.customerSignature
          : customerSignature // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryProofNote: freezed == deliveryProofNote
          ? _value.deliveryProofNote
          : deliveryProofNote // ignore: cast_nullable_to_non_nullable
              as String?,
      messages: freezed == messages
          ? _value._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<DeliveryMessage>?,
      lastCustomerContact: freezed == lastCustomerContact
          ? _value.lastCustomerContact
          : lastCustomerContact // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      customerRating: freezed == customerRating
          ? _value.customerRating
          : customerRating // ignore: cast_nullable_to_non_nullable
              as double?,
      customerFeedback: freezed == customerFeedback
          ? _value.customerFeedback
          : customerFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      driverSelfRating: freezed == driverSelfRating
          ? _value.driverSelfRating
          : driverSelfRating // ignore: cast_nullable_to_non_nullable
              as double?,
      driverNotes: freezed == driverNotes
          ? _value.driverNotes
          : driverNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      issues: freezed == issues
          ? _value._issues
          : issues // ignore: cast_nullable_to_non_nullable
              as List<DeliveryIssue>?,
      needsSupport: freezed == needsSupport
          ? _value.needsSupport
          : needsSupport // ignore: cast_nullable_to_non_nullable
              as bool?,
      supportNotes: freezed == supportNotes
          ? _value.supportNotes
          : supportNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryFee: freezed == deliveryFee
          ? _value.deliveryFee
          : deliveryFee // ignore: cast_nullable_to_non_nullable
              as double?,
      driverEarnings: freezed == driverEarnings
          ? _value.driverEarnings
          : driverEarnings // ignore: cast_nullable_to_non_nullable
              as double?,
      tips: freezed == tips
          ? _value.tips
          : tips // ignore: cast_nullable_to_non_nullable
              as double?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryImpl implements _Delivery {
  const _$DeliveryImpl(
      {required this.id,
      required this.orderId,
      required this.driverId,
      required this.customerId,
      required this.status,
      required this.pickupAddress,
      required this.deliveryAddress,
      required this.assignedAt,
      this.estimatedPickupTime,
      this.actualPickupTime,
      this.estimatedDeliveryTime,
      this.actualDeliveryTime,
      final List<RoutePoint>? route,
      this.totalDistance,
      this.estimatedDuration,
      this.navigationInstructions,
      this.currentLocation,
      this.lastLocationUpdate,
      required final List<DeliveryItem> items,
      this.totalWeight,
      this.specialInstructions,
      this.deliveryNotes,
      required this.paymentMethod,
      this.cashToCollect,
      this.paymentCollected,
      final List<String>? pickupPhotos,
      final List<String>? deliveryPhotos,
      this.customerSignature,
      this.deliveryProofNote,
      final List<DeliveryMessage>? messages,
      this.lastCustomerContact,
      this.customerRating,
      this.customerFeedback,
      this.driverSelfRating,
      this.driverNotes,
      final List<DeliveryIssue>? issues,
      this.needsSupport,
      this.supportNotes,
      this.deliveryFee,
      this.driverEarnings,
      this.tips,
      this.updatedAt,
      final Map<String, dynamic>? metadata})
      : _route = route,
        _items = items,
        _pickupPhotos = pickupPhotos,
        _deliveryPhotos = deliveryPhotos,
        _messages = messages,
        _issues = issues,
        _metadata = metadata;

  factory _$DeliveryImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryImplFromJson(json);

  @override
  final String id;
  @override
  final String orderId;
  @override
  final String driverId;
  @override
  final String customerId;
  @override
  final DeliveryStatus status;
  @override
  final DeliveryAddress pickupAddress;
  @override
  final DeliveryAddress deliveryAddress;
  @override
  final DateTime assignedAt;
// Timing
  @override
  final DateTime? estimatedPickupTime;
  @override
  final DateTime? actualPickupTime;
  @override
  final DateTime? estimatedDeliveryTime;
  @override
  final DateTime? actualDeliveryTime;
// Route & Navigation
  final List<RoutePoint>? _route;
// Route & Navigation
  @override
  List<RoutePoint>? get route {
    final value = _route;
    if (value == null) return null;
    if (_route is EqualUnmodifiableListView) return _route;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final double? totalDistance;
  @override
  final int? estimatedDuration;
// in minutes
  @override
  final String? navigationInstructions;
// Current Location
  @override
  final LocationPoint? currentLocation;
  @override
  final DateTime? lastLocationUpdate;
// Delivery Details
  final List<DeliveryItem> _items;
// Delivery Details
  @override
  List<DeliveryItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final double? totalWeight;
  @override
  final String? specialInstructions;
  @override
  final String? deliveryNotes;
// Payment
  @override
  final PaymentMethod paymentMethod;
  @override
  final double? cashToCollect;
  @override
  final bool? paymentCollected;
// Photos & Proof
  final List<String>? _pickupPhotos;
// Photos & Proof
  @override
  List<String>? get pickupPhotos {
    final value = _pickupPhotos;
    if (value == null) return null;
    if (_pickupPhotos is EqualUnmodifiableListView) return _pickupPhotos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _deliveryPhotos;
  @override
  List<String>? get deliveryPhotos {
    final value = _deliveryPhotos;
    if (value == null) return null;
    if (_deliveryPhotos is EqualUnmodifiableListView) return _deliveryPhotos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? customerSignature;
  @override
  final String? deliveryProofNote;
// Communication
  final List<DeliveryMessage>? _messages;
// Communication
  @override
  List<DeliveryMessage>? get messages {
    final value = _messages;
    if (value == null) return null;
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final DateTime? lastCustomerContact;
// Ratings & Feedback
  @override
  final double? customerRating;
  @override
  final String? customerFeedback;
  @override
  final double? driverSelfRating;
  @override
  final String? driverNotes;
// Issues & Support
  final List<DeliveryIssue>? _issues;
// Issues & Support
  @override
  List<DeliveryIssue>? get issues {
    final value = _issues;
    if (value == null) return null;
    if (_issues is EqualUnmodifiableListView) return _issues;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? needsSupport;
  @override
  final String? supportNotes;
// Earnings
  @override
  final double? deliveryFee;
  @override
  final double? driverEarnings;
  @override
  final double? tips;
// Metadata
  @override
  final DateTime? updatedAt;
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
    return 'Delivery(id: $id, orderId: $orderId, driverId: $driverId, customerId: $customerId, status: $status, pickupAddress: $pickupAddress, deliveryAddress: $deliveryAddress, assignedAt: $assignedAt, estimatedPickupTime: $estimatedPickupTime, actualPickupTime: $actualPickupTime, estimatedDeliveryTime: $estimatedDeliveryTime, actualDeliveryTime: $actualDeliveryTime, route: $route, totalDistance: $totalDistance, estimatedDuration: $estimatedDuration, navigationInstructions: $navigationInstructions, currentLocation: $currentLocation, lastLocationUpdate: $lastLocationUpdate, items: $items, totalWeight: $totalWeight, specialInstructions: $specialInstructions, deliveryNotes: $deliveryNotes, paymentMethod: $paymentMethod, cashToCollect: $cashToCollect, paymentCollected: $paymentCollected, pickupPhotos: $pickupPhotos, deliveryPhotos: $deliveryPhotos, customerSignature: $customerSignature, deliveryProofNote: $deliveryProofNote, messages: $messages, lastCustomerContact: $lastCustomerContact, customerRating: $customerRating, customerFeedback: $customerFeedback, driverSelfRating: $driverSelfRating, driverNotes: $driverNotes, issues: $issues, needsSupport: $needsSupport, supportNotes: $supportNotes, deliveryFee: $deliveryFee, driverEarnings: $driverEarnings, tips: $tips, updatedAt: $updatedAt, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.pickupAddress, pickupAddress) ||
                other.pickupAddress == pickupAddress) &&
            (identical(other.deliveryAddress, deliveryAddress) ||
                other.deliveryAddress == deliveryAddress) &&
            (identical(other.assignedAt, assignedAt) ||
                other.assignedAt == assignedAt) &&
            (identical(other.estimatedPickupTime, estimatedPickupTime) ||
                other.estimatedPickupTime == estimatedPickupTime) &&
            (identical(other.actualPickupTime, actualPickupTime) ||
                other.actualPickupTime == actualPickupTime) &&
            (identical(other.estimatedDeliveryTime, estimatedDeliveryTime) ||
                other.estimatedDeliveryTime == estimatedDeliveryTime) &&
            (identical(other.actualDeliveryTime, actualDeliveryTime) ||
                other.actualDeliveryTime == actualDeliveryTime) &&
            const DeepCollectionEquality().equals(other._route, _route) &&
            (identical(other.totalDistance, totalDistance) ||
                other.totalDistance == totalDistance) &&
            (identical(other.estimatedDuration, estimatedDuration) ||
                other.estimatedDuration == estimatedDuration) &&
            (identical(other.navigationInstructions, navigationInstructions) ||
                other.navigationInstructions == navigationInstructions) &&
            (identical(other.currentLocation, currentLocation) ||
                other.currentLocation == currentLocation) &&
            (identical(other.lastLocationUpdate, lastLocationUpdate) ||
                other.lastLocationUpdate == lastLocationUpdate) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.totalWeight, totalWeight) ||
                other.totalWeight == totalWeight) &&
            (identical(other.specialInstructions, specialInstructions) ||
                other.specialInstructions == specialInstructions) &&
            (identical(other.deliveryNotes, deliveryNotes) ||
                other.deliveryNotes == deliveryNotes) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.cashToCollect, cashToCollect) ||
                other.cashToCollect == cashToCollect) &&
            (identical(other.paymentCollected, paymentCollected) ||
                other.paymentCollected == paymentCollected) &&
            const DeepCollectionEquality()
                .equals(other._pickupPhotos, _pickupPhotos) &&
            const DeepCollectionEquality()
                .equals(other._deliveryPhotos, _deliveryPhotos) &&
            (identical(other.customerSignature, customerSignature) ||
                other.customerSignature == customerSignature) &&
            (identical(other.deliveryProofNote, deliveryProofNote) ||
                other.deliveryProofNote == deliveryProofNote) &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            (identical(other.lastCustomerContact, lastCustomerContact) ||
                other.lastCustomerContact == lastCustomerContact) &&
            (identical(other.customerRating, customerRating) ||
                other.customerRating == customerRating) &&
            (identical(other.customerFeedback, customerFeedback) ||
                other.customerFeedback == customerFeedback) &&
            (identical(other.driverSelfRating, driverSelfRating) ||
                other.driverSelfRating == driverSelfRating) &&
            (identical(other.driverNotes, driverNotes) ||
                other.driverNotes == driverNotes) &&
            const DeepCollectionEquality().equals(other._issues, _issues) &&
            (identical(other.needsSupport, needsSupport) ||
                other.needsSupport == needsSupport) &&
            (identical(other.supportNotes, supportNotes) ||
                other.supportNotes == supportNotes) &&
            (identical(other.deliveryFee, deliveryFee) ||
                other.deliveryFee == deliveryFee) &&
            (identical(other.driverEarnings, driverEarnings) ||
                other.driverEarnings == driverEarnings) &&
            (identical(other.tips, tips) || other.tips == tips) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        orderId,
        driverId,
        customerId,
        status,
        pickupAddress,
        deliveryAddress,
        assignedAt,
        estimatedPickupTime,
        actualPickupTime,
        estimatedDeliveryTime,
        actualDeliveryTime,
        const DeepCollectionEquality().hash(_route),
        totalDistance,
        estimatedDuration,
        navigationInstructions,
        currentLocation,
        lastLocationUpdate,
        const DeepCollectionEquality().hash(_items),
        totalWeight,
        specialInstructions,
        deliveryNotes,
        paymentMethod,
        cashToCollect,
        paymentCollected,
        const DeepCollectionEquality().hash(_pickupPhotos),
        const DeepCollectionEquality().hash(_deliveryPhotos),
        customerSignature,
        deliveryProofNote,
        const DeepCollectionEquality().hash(_messages),
        lastCustomerContact,
        customerRating,
        customerFeedback,
        driverSelfRating,
        driverNotes,
        const DeepCollectionEquality().hash(_issues),
        needsSupport,
        supportNotes,
        deliveryFee,
        driverEarnings,
        tips,
        updatedAt,
        const DeepCollectionEquality().hash(_metadata)
      ]);

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryImplCopyWith<_$DeliveryImpl> get copyWith =>
      __$$DeliveryImplCopyWithImpl<_$DeliveryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryImplToJson(
      this,
    );
  }
}

abstract class _Delivery implements Delivery {
  const factory _Delivery(
      {required final String id,
      required final String orderId,
      required final String driverId,
      required final String customerId,
      required final DeliveryStatus status,
      required final DeliveryAddress pickupAddress,
      required final DeliveryAddress deliveryAddress,
      required final DateTime assignedAt,
      final DateTime? estimatedPickupTime,
      final DateTime? actualPickupTime,
      final DateTime? estimatedDeliveryTime,
      final DateTime? actualDeliveryTime,
      final List<RoutePoint>? route,
      final double? totalDistance,
      final int? estimatedDuration,
      final String? navigationInstructions,
      final LocationPoint? currentLocation,
      final DateTime? lastLocationUpdate,
      required final List<DeliveryItem> items,
      final double? totalWeight,
      final String? specialInstructions,
      final String? deliveryNotes,
      required final PaymentMethod paymentMethod,
      final double? cashToCollect,
      final bool? paymentCollected,
      final List<String>? pickupPhotos,
      final List<String>? deliveryPhotos,
      final String? customerSignature,
      final String? deliveryProofNote,
      final List<DeliveryMessage>? messages,
      final DateTime? lastCustomerContact,
      final double? customerRating,
      final String? customerFeedback,
      final double? driverSelfRating,
      final String? driverNotes,
      final List<DeliveryIssue>? issues,
      final bool? needsSupport,
      final String? supportNotes,
      final double? deliveryFee,
      final double? driverEarnings,
      final double? tips,
      final DateTime? updatedAt,
      final Map<String, dynamic>? metadata}) = _$DeliveryImpl;

  factory _Delivery.fromJson(Map<String, dynamic> json) =
      _$DeliveryImpl.fromJson;

  @override
  String get id;
  @override
  String get orderId;
  @override
  String get driverId;
  @override
  String get customerId;
  @override
  DeliveryStatus get status;
  @override
  DeliveryAddress get pickupAddress;
  @override
  DeliveryAddress get deliveryAddress;
  @override
  DateTime get assignedAt; // Timing
  @override
  DateTime? get estimatedPickupTime;
  @override
  DateTime? get actualPickupTime;
  @override
  DateTime? get estimatedDeliveryTime;
  @override
  DateTime? get actualDeliveryTime; // Route & Navigation
  @override
  List<RoutePoint>? get route;
  @override
  double? get totalDistance;
  @override
  int? get estimatedDuration; // in minutes
  @override
  String? get navigationInstructions; // Current Location
  @override
  LocationPoint? get currentLocation;
  @override
  DateTime? get lastLocationUpdate; // Delivery Details
  @override
  List<DeliveryItem> get items;
  @override
  double? get totalWeight;
  @override
  String? get specialInstructions;
  @override
  String? get deliveryNotes; // Payment
  @override
  PaymentMethod get paymentMethod;
  @override
  double? get cashToCollect;
  @override
  bool? get paymentCollected; // Photos & Proof
  @override
  List<String>? get pickupPhotos;
  @override
  List<String>? get deliveryPhotos;
  @override
  String? get customerSignature;
  @override
  String? get deliveryProofNote; // Communication
  @override
  List<DeliveryMessage>? get messages;
  @override
  DateTime? get lastCustomerContact; // Ratings & Feedback
  @override
  double? get customerRating;
  @override
  String? get customerFeedback;
  @override
  double? get driverSelfRating;
  @override
  String? get driverNotes; // Issues & Support
  @override
  List<DeliveryIssue>? get issues;
  @override
  bool? get needsSupport;
  @override
  String? get supportNotes; // Earnings
  @override
  double? get deliveryFee;
  @override
  double? get driverEarnings;
  @override
  double? get tips; // Metadata
  @override
  DateTime? get updatedAt;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryImplCopyWith<_$DeliveryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeliveryItem _$DeliveryItemFromJson(Map<String, dynamic> json) {
  return _DeliveryItem.fromJson(json);
}

/// @nodoc
mixin _$DeliveryItem {
  String get productId => throw _privateConstructorUsedError;
  String get productName => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String? get productImage => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get specialHandling => throw _privateConstructorUsedError;
  bool? get isTemperatureSensitive => throw _privateConstructorUsedError;
  bool? get isFragile => throw _privateConstructorUsedError;
  bool? get requiresRefrigeration =>
      throw _privateConstructorUsedError; // Status
  DeliveryItemStatus? get status => throw _privateConstructorUsedError;
  String? get statusNote => throw _privateConstructorUsedError;

  /// Serializes this DeliveryItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeliveryItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeliveryItemCopyWith<DeliveryItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryItemCopyWith<$Res> {
  factory $DeliveryItemCopyWith(
          DeliveryItem value, $Res Function(DeliveryItem) then) =
      _$DeliveryItemCopyWithImpl<$Res, DeliveryItem>;
  @useResult
  $Res call(
      {String productId,
      String productName,
      double quantity,
      String unit,
      String? productImage,
      String? description,
      String? specialHandling,
      bool? isTemperatureSensitive,
      bool? isFragile,
      bool? requiresRefrigeration,
      DeliveryItemStatus? status,
      String? statusNote});
}

/// @nodoc
class _$DeliveryItemCopyWithImpl<$Res, $Val extends DeliveryItem>
    implements $DeliveryItemCopyWith<$Res> {
  _$DeliveryItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeliveryItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? productImage = freezed,
    Object? description = freezed,
    Object? specialHandling = freezed,
    Object? isTemperatureSensitive = freezed,
    Object? isFragile = freezed,
    Object? requiresRefrigeration = freezed,
    Object? status = freezed,
    Object? statusNote = freezed,
  }) {
    return _then(_value.copyWith(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      productImage: freezed == productImage
          ? _value.productImage
          : productImage // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      specialHandling: freezed == specialHandling
          ? _value.specialHandling
          : specialHandling // ignore: cast_nullable_to_non_nullable
              as String?,
      isTemperatureSensitive: freezed == isTemperatureSensitive
          ? _value.isTemperatureSensitive
          : isTemperatureSensitive // ignore: cast_nullable_to_non_nullable
              as bool?,
      isFragile: freezed == isFragile
          ? _value.isFragile
          : isFragile // ignore: cast_nullable_to_non_nullable
              as bool?,
      requiresRefrigeration: freezed == requiresRefrigeration
          ? _value.requiresRefrigeration
          : requiresRefrigeration // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as DeliveryItemStatus?,
      statusNote: freezed == statusNote
          ? _value.statusNote
          : statusNote // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeliveryItemImplCopyWith<$Res>
    implements $DeliveryItemCopyWith<$Res> {
  factory _$$DeliveryItemImplCopyWith(
          _$DeliveryItemImpl value, $Res Function(_$DeliveryItemImpl) then) =
      __$$DeliveryItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String productId,
      String productName,
      double quantity,
      String unit,
      String? productImage,
      String? description,
      String? specialHandling,
      bool? isTemperatureSensitive,
      bool? isFragile,
      bool? requiresRefrigeration,
      DeliveryItemStatus? status,
      String? statusNote});
}

/// @nodoc
class __$$DeliveryItemImplCopyWithImpl<$Res>
    extends _$DeliveryItemCopyWithImpl<$Res, _$DeliveryItemImpl>
    implements _$$DeliveryItemImplCopyWith<$Res> {
  __$$DeliveryItemImplCopyWithImpl(
      _$DeliveryItemImpl _value, $Res Function(_$DeliveryItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeliveryItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? productImage = freezed,
    Object? description = freezed,
    Object? specialHandling = freezed,
    Object? isTemperatureSensitive = freezed,
    Object? isFragile = freezed,
    Object? requiresRefrigeration = freezed,
    Object? status = freezed,
    Object? statusNote = freezed,
  }) {
    return _then(_$DeliveryItemImpl(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      productImage: freezed == productImage
          ? _value.productImage
          : productImage // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      specialHandling: freezed == specialHandling
          ? _value.specialHandling
          : specialHandling // ignore: cast_nullable_to_non_nullable
              as String?,
      isTemperatureSensitive: freezed == isTemperatureSensitive
          ? _value.isTemperatureSensitive
          : isTemperatureSensitive // ignore: cast_nullable_to_non_nullable
              as bool?,
      isFragile: freezed == isFragile
          ? _value.isFragile
          : isFragile // ignore: cast_nullable_to_non_nullable
              as bool?,
      requiresRefrigeration: freezed == requiresRefrigeration
          ? _value.requiresRefrigeration
          : requiresRefrigeration // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as DeliveryItemStatus?,
      statusNote: freezed == statusNote
          ? _value.statusNote
          : statusNote // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryItemImpl implements _DeliveryItem {
  const _$DeliveryItemImpl(
      {required this.productId,
      required this.productName,
      required this.quantity,
      required this.unit,
      this.productImage,
      this.description,
      this.specialHandling,
      this.isTemperatureSensitive,
      this.isFragile,
      this.requiresRefrigeration,
      this.status,
      this.statusNote});

  factory _$DeliveryItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryItemImplFromJson(json);

  @override
  final String productId;
  @override
  final String productName;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final String? productImage;
  @override
  final String? description;
  @override
  final String? specialHandling;
  @override
  final bool? isTemperatureSensitive;
  @override
  final bool? isFragile;
  @override
  final bool? requiresRefrigeration;
// Status
  @override
  final DeliveryItemStatus? status;
  @override
  final String? statusNote;

  @override
  String toString() {
    return 'DeliveryItem(productId: $productId, productName: $productName, quantity: $quantity, unit: $unit, productImage: $productImage, description: $description, specialHandling: $specialHandling, isTemperatureSensitive: $isTemperatureSensitive, isFragile: $isFragile, requiresRefrigeration: $requiresRefrigeration, status: $status, statusNote: $statusNote)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryItemImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.productImage, productImage) ||
                other.productImage == productImage) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.specialHandling, specialHandling) ||
                other.specialHandling == specialHandling) &&
            (identical(other.isTemperatureSensitive, isTemperatureSensitive) ||
                other.isTemperatureSensitive == isTemperatureSensitive) &&
            (identical(other.isFragile, isFragile) ||
                other.isFragile == isFragile) &&
            (identical(other.requiresRefrigeration, requiresRefrigeration) ||
                other.requiresRefrigeration == requiresRefrigeration) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusNote, statusNote) ||
                other.statusNote == statusNote));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      productId,
      productName,
      quantity,
      unit,
      productImage,
      description,
      specialHandling,
      isTemperatureSensitive,
      isFragile,
      requiresRefrigeration,
      status,
      statusNote);

  /// Create a copy of DeliveryItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryItemImplCopyWith<_$DeliveryItemImpl> get copyWith =>
      __$$DeliveryItemImplCopyWithImpl<_$DeliveryItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryItemImplToJson(
      this,
    );
  }
}

abstract class _DeliveryItem implements DeliveryItem {
  const factory _DeliveryItem(
      {required final String productId,
      required final String productName,
      required final double quantity,
      required final String unit,
      final String? productImage,
      final String? description,
      final String? specialHandling,
      final bool? isTemperatureSensitive,
      final bool? isFragile,
      final bool? requiresRefrigeration,
      final DeliveryItemStatus? status,
      final String? statusNote}) = _$DeliveryItemImpl;

  factory _DeliveryItem.fromJson(Map<String, dynamic> json) =
      _$DeliveryItemImpl.fromJson;

  @override
  String get productId;
  @override
  String get productName;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  String? get productImage;
  @override
  String? get description;
  @override
  String? get specialHandling;
  @override
  bool? get isTemperatureSensitive;
  @override
  bool? get isFragile;
  @override
  bool? get requiresRefrigeration; // Status
  @override
  DeliveryItemStatus? get status;
  @override
  String? get statusNote;

  /// Create a copy of DeliveryItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryItemImplCopyWith<_$DeliveryItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocationPoint _$LocationPointFromJson(Map<String, dynamic> json) {
  return _LocationPoint.fromJson(json);
}

/// @nodoc
mixin _$LocationPoint {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  double? get accuracy => throw _privateConstructorUsedError;
  double? get altitude => throw _privateConstructorUsedError;
  double? get speed => throw _privateConstructorUsedError;
  double? get heading => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;

  /// Serializes this LocationPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationPointCopyWith<LocationPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationPointCopyWith<$Res> {
  factory $LocationPointCopyWith(
          LocationPoint value, $Res Function(LocationPoint) then) =
      _$LocationPointCopyWithImpl<$Res, LocationPoint>;
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      DateTime timestamp,
      double? accuracy,
      double? altitude,
      double? speed,
      double? heading,
      String? address});
}

/// @nodoc
class _$LocationPointCopyWithImpl<$Res, $Val extends LocationPoint>
    implements $LocationPointCopyWith<$Res> {
  _$LocationPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? timestamp = null,
    Object? accuracy = freezed,
    Object? altitude = freezed,
    Object? speed = freezed,
    Object? heading = freezed,
    Object? address = freezed,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      accuracy: freezed == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double?,
      altitude: freezed == altitude
          ? _value.altitude
          : altitude // ignore: cast_nullable_to_non_nullable
              as double?,
      speed: freezed == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double?,
      heading: freezed == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocationPointImplCopyWith<$Res>
    implements $LocationPointCopyWith<$Res> {
  factory _$$LocationPointImplCopyWith(
          _$LocationPointImpl value, $Res Function(_$LocationPointImpl) then) =
      __$$LocationPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      DateTime timestamp,
      double? accuracy,
      double? altitude,
      double? speed,
      double? heading,
      String? address});
}

/// @nodoc
class __$$LocationPointImplCopyWithImpl<$Res>
    extends _$LocationPointCopyWithImpl<$Res, _$LocationPointImpl>
    implements _$$LocationPointImplCopyWith<$Res> {
  __$$LocationPointImplCopyWithImpl(
      _$LocationPointImpl _value, $Res Function(_$LocationPointImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? timestamp = null,
    Object? accuracy = freezed,
    Object? altitude = freezed,
    Object? speed = freezed,
    Object? heading = freezed,
    Object? address = freezed,
  }) {
    return _then(_$LocationPointImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      accuracy: freezed == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double?,
      altitude: freezed == altitude
          ? _value.altitude
          : altitude // ignore: cast_nullable_to_non_nullable
              as double?,
      speed: freezed == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double?,
      heading: freezed == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationPointImpl implements _LocationPoint {
  const _$LocationPointImpl(
      {required this.latitude,
      required this.longitude,
      required this.timestamp,
      this.accuracy,
      this.altitude,
      this.speed,
      this.heading,
      this.address});

  factory _$LocationPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationPointImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final DateTime timestamp;
  @override
  final double? accuracy;
  @override
  final double? altitude;
  @override
  final double? speed;
  @override
  final double? heading;
  @override
  final String? address;

  @override
  String toString() {
    return 'LocationPoint(latitude: $latitude, longitude: $longitude, timestamp: $timestamp, accuracy: $accuracy, altitude: $altitude, speed: $speed, heading: $heading, address: $address)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationPointImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy) &&
            (identical(other.altitude, altitude) ||
                other.altitude == altitude) &&
            (identical(other.speed, speed) || other.speed == speed) &&
            (identical(other.heading, heading) || other.heading == heading) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, timestamp,
      accuracy, altitude, speed, heading, address);

  /// Create a copy of LocationPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationPointImplCopyWith<_$LocationPointImpl> get copyWith =>
      __$$LocationPointImplCopyWithImpl<_$LocationPointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationPointImplToJson(
      this,
    );
  }
}

abstract class _LocationPoint implements LocationPoint {
  const factory _LocationPoint(
      {required final double latitude,
      required final double longitude,
      required final DateTime timestamp,
      final double? accuracy,
      final double? altitude,
      final double? speed,
      final double? heading,
      final String? address}) = _$LocationPointImpl;

  factory _LocationPoint.fromJson(Map<String, dynamic> json) =
      _$LocationPointImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  DateTime get timestamp;
  @override
  double? get accuracy;
  @override
  double? get altitude;
  @override
  double? get speed;
  @override
  double? get heading;
  @override
  String? get address;

  /// Create a copy of LocationPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationPointImplCopyWith<_$LocationPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RoutePoint _$RoutePointFromJson(Map<String, dynamic> json) {
  return _RoutePoint.fromJson(json);
}

/// @nodoc
mixin _$RoutePoint {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  int get sequence => throw _privateConstructorUsedError;
  String? get instruction => throw _privateConstructorUsedError;
  double? get distanceToNext => throw _privateConstructorUsedError;
  int? get timeToNext => throw _privateConstructorUsedError; // in seconds
  String? get streetName => throw _privateConstructorUsedError;
  String? get landmark => throw _privateConstructorUsedError;

  /// Serializes this RoutePoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoutePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoutePointCopyWith<RoutePoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoutePointCopyWith<$Res> {
  factory $RoutePointCopyWith(
          RoutePoint value, $Res Function(RoutePoint) then) =
      _$RoutePointCopyWithImpl<$Res, RoutePoint>;
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      int sequence,
      String? instruction,
      double? distanceToNext,
      int? timeToNext,
      String? streetName,
      String? landmark});
}

/// @nodoc
class _$RoutePointCopyWithImpl<$Res, $Val extends RoutePoint>
    implements $RoutePointCopyWith<$Res> {
  _$RoutePointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoutePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? sequence = null,
    Object? instruction = freezed,
    Object? distanceToNext = freezed,
    Object? timeToNext = freezed,
    Object? streetName = freezed,
    Object? landmark = freezed,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
      instruction: freezed == instruction
          ? _value.instruction
          : instruction // ignore: cast_nullable_to_non_nullable
              as String?,
      distanceToNext: freezed == distanceToNext
          ? _value.distanceToNext
          : distanceToNext // ignore: cast_nullable_to_non_nullable
              as double?,
      timeToNext: freezed == timeToNext
          ? _value.timeToNext
          : timeToNext // ignore: cast_nullable_to_non_nullable
              as int?,
      streetName: freezed == streetName
          ? _value.streetName
          : streetName // ignore: cast_nullable_to_non_nullable
              as String?,
      landmark: freezed == landmark
          ? _value.landmark
          : landmark // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoutePointImplCopyWith<$Res>
    implements $RoutePointCopyWith<$Res> {
  factory _$$RoutePointImplCopyWith(
          _$RoutePointImpl value, $Res Function(_$RoutePointImpl) then) =
      __$$RoutePointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      int sequence,
      String? instruction,
      double? distanceToNext,
      int? timeToNext,
      String? streetName,
      String? landmark});
}

/// @nodoc
class __$$RoutePointImplCopyWithImpl<$Res>
    extends _$RoutePointCopyWithImpl<$Res, _$RoutePointImpl>
    implements _$$RoutePointImplCopyWith<$Res> {
  __$$RoutePointImplCopyWithImpl(
      _$RoutePointImpl _value, $Res Function(_$RoutePointImpl) _then)
      : super(_value, _then);

  /// Create a copy of RoutePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? sequence = null,
    Object? instruction = freezed,
    Object? distanceToNext = freezed,
    Object? timeToNext = freezed,
    Object? streetName = freezed,
    Object? landmark = freezed,
  }) {
    return _then(_$RoutePointImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      sequence: null == sequence
          ? _value.sequence
          : sequence // ignore: cast_nullable_to_non_nullable
              as int,
      instruction: freezed == instruction
          ? _value.instruction
          : instruction // ignore: cast_nullable_to_non_nullable
              as String?,
      distanceToNext: freezed == distanceToNext
          ? _value.distanceToNext
          : distanceToNext // ignore: cast_nullable_to_non_nullable
              as double?,
      timeToNext: freezed == timeToNext
          ? _value.timeToNext
          : timeToNext // ignore: cast_nullable_to_non_nullable
              as int?,
      streetName: freezed == streetName
          ? _value.streetName
          : streetName // ignore: cast_nullable_to_non_nullable
              as String?,
      landmark: freezed == landmark
          ? _value.landmark
          : landmark // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoutePointImpl implements _RoutePoint {
  const _$RoutePointImpl(
      {required this.latitude,
      required this.longitude,
      required this.sequence,
      this.instruction,
      this.distanceToNext,
      this.timeToNext,
      this.streetName,
      this.landmark});

  factory _$RoutePointImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoutePointImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final int sequence;
  @override
  final String? instruction;
  @override
  final double? distanceToNext;
  @override
  final int? timeToNext;
// in seconds
  @override
  final String? streetName;
  @override
  final String? landmark;

  @override
  String toString() {
    return 'RoutePoint(latitude: $latitude, longitude: $longitude, sequence: $sequence, instruction: $instruction, distanceToNext: $distanceToNext, timeToNext: $timeToNext, streetName: $streetName, landmark: $landmark)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoutePointImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.sequence, sequence) ||
                other.sequence == sequence) &&
            (identical(other.instruction, instruction) ||
                other.instruction == instruction) &&
            (identical(other.distanceToNext, distanceToNext) ||
                other.distanceToNext == distanceToNext) &&
            (identical(other.timeToNext, timeToNext) ||
                other.timeToNext == timeToNext) &&
            (identical(other.streetName, streetName) ||
                other.streetName == streetName) &&
            (identical(other.landmark, landmark) ||
                other.landmark == landmark));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, sequence,
      instruction, distanceToNext, timeToNext, streetName, landmark);

  /// Create a copy of RoutePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoutePointImplCopyWith<_$RoutePointImpl> get copyWith =>
      __$$RoutePointImplCopyWithImpl<_$RoutePointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoutePointImplToJson(
      this,
    );
  }
}

abstract class _RoutePoint implements RoutePoint {
  const factory _RoutePoint(
      {required final double latitude,
      required final double longitude,
      required final int sequence,
      final String? instruction,
      final double? distanceToNext,
      final int? timeToNext,
      final String? streetName,
      final String? landmark}) = _$RoutePointImpl;

  factory _RoutePoint.fromJson(Map<String, dynamic> json) =
      _$RoutePointImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  int get sequence;
  @override
  String? get instruction;
  @override
  double? get distanceToNext;
  @override
  int? get timeToNext; // in seconds
  @override
  String? get streetName;
  @override
  String? get landmark;

  /// Create a copy of RoutePoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoutePointImplCopyWith<_$RoutePointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeliveryAddress _$DeliveryAddressFromJson(Map<String, dynamic> json) {
  return _DeliveryAddress.fromJson(json);
}

/// @nodoc
mixin _$DeliveryAddress {
  String get fullAddress => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  String get zipCode => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  String? get landmark => throw _privateConstructorUsedError;
  String? get contactPerson => throw _privateConstructorUsedError;
  String? get contactPhone => throw _privateConstructorUsedError;
  String? get accessInstructions => throw _privateConstructorUsedError;

  /// Serializes this DeliveryAddress to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeliveryAddress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeliveryAddressCopyWith<DeliveryAddress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryAddressCopyWith<$Res> {
  factory $DeliveryAddressCopyWith(
          DeliveryAddress value, $Res Function(DeliveryAddress) then) =
      _$DeliveryAddressCopyWithImpl<$Res, DeliveryAddress>;
  @useResult
  $Res call(
      {String fullAddress,
      String city,
      String state,
      String zipCode,
      double latitude,
      double longitude,
      String? landmark,
      String? contactPerson,
      String? contactPhone,
      String? accessInstructions});
}

/// @nodoc
class _$DeliveryAddressCopyWithImpl<$Res, $Val extends DeliveryAddress>
    implements $DeliveryAddressCopyWith<$Res> {
  _$DeliveryAddressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeliveryAddress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullAddress = null,
    Object? city = null,
    Object? state = null,
    Object? zipCode = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? landmark = freezed,
    Object? contactPerson = freezed,
    Object? contactPhone = freezed,
    Object? accessInstructions = freezed,
  }) {
    return _then(_value.copyWith(
      fullAddress: null == fullAddress
          ? _value.fullAddress
          : fullAddress // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      zipCode: null == zipCode
          ? _value.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      landmark: freezed == landmark
          ? _value.landmark
          : landmark // ignore: cast_nullable_to_non_nullable
              as String?,
      contactPerson: freezed == contactPerson
          ? _value.contactPerson
          : contactPerson // ignore: cast_nullable_to_non_nullable
              as String?,
      contactPhone: freezed == contactPhone
          ? _value.contactPhone
          : contactPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      accessInstructions: freezed == accessInstructions
          ? _value.accessInstructions
          : accessInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeliveryAddressImplCopyWith<$Res>
    implements $DeliveryAddressCopyWith<$Res> {
  factory _$$DeliveryAddressImplCopyWith(_$DeliveryAddressImpl value,
          $Res Function(_$DeliveryAddressImpl) then) =
      __$$DeliveryAddressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String fullAddress,
      String city,
      String state,
      String zipCode,
      double latitude,
      double longitude,
      String? landmark,
      String? contactPerson,
      String? contactPhone,
      String? accessInstructions});
}

/// @nodoc
class __$$DeliveryAddressImplCopyWithImpl<$Res>
    extends _$DeliveryAddressCopyWithImpl<$Res, _$DeliveryAddressImpl>
    implements _$$DeliveryAddressImplCopyWith<$Res> {
  __$$DeliveryAddressImplCopyWithImpl(
      _$DeliveryAddressImpl _value, $Res Function(_$DeliveryAddressImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeliveryAddress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullAddress = null,
    Object? city = null,
    Object? state = null,
    Object? zipCode = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? landmark = freezed,
    Object? contactPerson = freezed,
    Object? contactPhone = freezed,
    Object? accessInstructions = freezed,
  }) {
    return _then(_$DeliveryAddressImpl(
      fullAddress: null == fullAddress
          ? _value.fullAddress
          : fullAddress // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      zipCode: null == zipCode
          ? _value.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      landmark: freezed == landmark
          ? _value.landmark
          : landmark // ignore: cast_nullable_to_non_nullable
              as String?,
      contactPerson: freezed == contactPerson
          ? _value.contactPerson
          : contactPerson // ignore: cast_nullable_to_non_nullable
              as String?,
      contactPhone: freezed == contactPhone
          ? _value.contactPhone
          : contactPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      accessInstructions: freezed == accessInstructions
          ? _value.accessInstructions
          : accessInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryAddressImpl implements _DeliveryAddress {
  const _$DeliveryAddressImpl(
      {required this.fullAddress,
      required this.city,
      required this.state,
      required this.zipCode,
      required this.latitude,
      required this.longitude,
      this.landmark,
      this.contactPerson,
      this.contactPhone,
      this.accessInstructions});

  factory _$DeliveryAddressImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryAddressImplFromJson(json);

  @override
  final String fullAddress;
  @override
  final String city;
  @override
  final String state;
  @override
  final String zipCode;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final String? landmark;
  @override
  final String? contactPerson;
  @override
  final String? contactPhone;
  @override
  final String? accessInstructions;

  @override
  String toString() {
    return 'DeliveryAddress(fullAddress: $fullAddress, city: $city, state: $state, zipCode: $zipCode, latitude: $latitude, longitude: $longitude, landmark: $landmark, contactPerson: $contactPerson, contactPhone: $contactPhone, accessInstructions: $accessInstructions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryAddressImpl &&
            (identical(other.fullAddress, fullAddress) ||
                other.fullAddress == fullAddress) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.zipCode, zipCode) || other.zipCode == zipCode) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.landmark, landmark) ||
                other.landmark == landmark) &&
            (identical(other.contactPerson, contactPerson) ||
                other.contactPerson == contactPerson) &&
            (identical(other.contactPhone, contactPhone) ||
                other.contactPhone == contactPhone) &&
            (identical(other.accessInstructions, accessInstructions) ||
                other.accessInstructions == accessInstructions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      fullAddress,
      city,
      state,
      zipCode,
      latitude,
      longitude,
      landmark,
      contactPerson,
      contactPhone,
      accessInstructions);

  /// Create a copy of DeliveryAddress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryAddressImplCopyWith<_$DeliveryAddressImpl> get copyWith =>
      __$$DeliveryAddressImplCopyWithImpl<_$DeliveryAddressImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryAddressImplToJson(
      this,
    );
  }
}

abstract class _DeliveryAddress implements DeliveryAddress {
  const factory _DeliveryAddress(
      {required final String fullAddress,
      required final String city,
      required final String state,
      required final String zipCode,
      required final double latitude,
      required final double longitude,
      final String? landmark,
      final String? contactPerson,
      final String? contactPhone,
      final String? accessInstructions}) = _$DeliveryAddressImpl;

  factory _DeliveryAddress.fromJson(Map<String, dynamic> json) =
      _$DeliveryAddressImpl.fromJson;

  @override
  String get fullAddress;
  @override
  String get city;
  @override
  String get state;
  @override
  String get zipCode;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  String? get landmark;
  @override
  String? get contactPerson;
  @override
  String? get contactPhone;
  @override
  String? get accessInstructions;

  /// Create a copy of DeliveryAddress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryAddressImplCopyWith<_$DeliveryAddressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeliveryMessage _$DeliveryMessageFromJson(Map<String, dynamic> json) {
  return _DeliveryMessage.fromJson(json);
}

/// @nodoc
mixin _$DeliveryMessage {
  String get id => throw _privateConstructorUsedError;
  String get senderId => throw _privateConstructorUsedError;
  String get senderType =>
      throw _privateConstructorUsedError; // driver, customer, support
  String get message => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String? get messageType =>
      throw _privateConstructorUsedError; // text, image, location
  String? get imageUrl => throw _privateConstructorUsedError;
  LocationPoint? get location => throw _privateConstructorUsedError;
  bool? get isRead => throw _privateConstructorUsedError;

  /// Serializes this DeliveryMessage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeliveryMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeliveryMessageCopyWith<DeliveryMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryMessageCopyWith<$Res> {
  factory $DeliveryMessageCopyWith(
          DeliveryMessage value, $Res Function(DeliveryMessage) then) =
      _$DeliveryMessageCopyWithImpl<$Res, DeliveryMessage>;
  @useResult
  $Res call(
      {String id,
      String senderId,
      String senderType,
      String message,
      DateTime timestamp,
      String? messageType,
      String? imageUrl,
      LocationPoint? location,
      bool? isRead});

  $LocationPointCopyWith<$Res>? get location;
}

/// @nodoc
class _$DeliveryMessageCopyWithImpl<$Res, $Val extends DeliveryMessage>
    implements $DeliveryMessageCopyWith<$Res> {
  _$DeliveryMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeliveryMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? senderId = null,
    Object? senderType = null,
    Object? message = null,
    Object? timestamp = null,
    Object? messageType = freezed,
    Object? imageUrl = freezed,
    Object? location = freezed,
    Object? isRead = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      senderType: null == senderType
          ? _value.senderType
          : senderType // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      messageType: freezed == messageType
          ? _value.messageType
          : messageType // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LocationPoint?,
      isRead: freezed == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of DeliveryMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationPointCopyWith<$Res>? get location {
    if (_value.location == null) {
      return null;
    }

    return $LocationPointCopyWith<$Res>(_value.location!, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DeliveryMessageImplCopyWith<$Res>
    implements $DeliveryMessageCopyWith<$Res> {
  factory _$$DeliveryMessageImplCopyWith(_$DeliveryMessageImpl value,
          $Res Function(_$DeliveryMessageImpl) then) =
      __$$DeliveryMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String senderId,
      String senderType,
      String message,
      DateTime timestamp,
      String? messageType,
      String? imageUrl,
      LocationPoint? location,
      bool? isRead});

  @override
  $LocationPointCopyWith<$Res>? get location;
}

/// @nodoc
class __$$DeliveryMessageImplCopyWithImpl<$Res>
    extends _$DeliveryMessageCopyWithImpl<$Res, _$DeliveryMessageImpl>
    implements _$$DeliveryMessageImplCopyWith<$Res> {
  __$$DeliveryMessageImplCopyWithImpl(
      _$DeliveryMessageImpl _value, $Res Function(_$DeliveryMessageImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeliveryMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? senderId = null,
    Object? senderType = null,
    Object? message = null,
    Object? timestamp = null,
    Object? messageType = freezed,
    Object? imageUrl = freezed,
    Object? location = freezed,
    Object? isRead = freezed,
  }) {
    return _then(_$DeliveryMessageImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      senderType: null == senderType
          ? _value.senderType
          : senderType // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      messageType: freezed == messageType
          ? _value.messageType
          : messageType // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LocationPoint?,
      isRead: freezed == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryMessageImpl implements _DeliveryMessage {
  const _$DeliveryMessageImpl(
      {required this.id,
      required this.senderId,
      required this.senderType,
      required this.message,
      required this.timestamp,
      this.messageType,
      this.imageUrl,
      this.location,
      this.isRead});

  factory _$DeliveryMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryMessageImplFromJson(json);

  @override
  final String id;
  @override
  final String senderId;
  @override
  final String senderType;
// driver, customer, support
  @override
  final String message;
  @override
  final DateTime timestamp;
  @override
  final String? messageType;
// text, image, location
  @override
  final String? imageUrl;
  @override
  final LocationPoint? location;
  @override
  final bool? isRead;

  @override
  String toString() {
    return 'DeliveryMessage(id: $id, senderId: $senderId, senderType: $senderType, message: $message, timestamp: $timestamp, messageType: $messageType, imageUrl: $imageUrl, location: $location, isRead: $isRead)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryMessageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.senderType, senderType) ||
                other.senderType == senderType) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.messageType, messageType) ||
                other.messageType == messageType) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.isRead, isRead) || other.isRead == isRead));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, senderId, senderType,
      message, timestamp, messageType, imageUrl, location, isRead);

  /// Create a copy of DeliveryMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryMessageImplCopyWith<_$DeliveryMessageImpl> get copyWith =>
      __$$DeliveryMessageImplCopyWithImpl<_$DeliveryMessageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryMessageImplToJson(
      this,
    );
  }
}

abstract class _DeliveryMessage implements DeliveryMessage {
  const factory _DeliveryMessage(
      {required final String id,
      required final String senderId,
      required final String senderType,
      required final String message,
      required final DateTime timestamp,
      final String? messageType,
      final String? imageUrl,
      final LocationPoint? location,
      final bool? isRead}) = _$DeliveryMessageImpl;

  factory _DeliveryMessage.fromJson(Map<String, dynamic> json) =
      _$DeliveryMessageImpl.fromJson;

  @override
  String get id;
  @override
  String get senderId;
  @override
  String get senderType; // driver, customer, support
  @override
  String get message;
  @override
  DateTime get timestamp;
  @override
  String? get messageType; // text, image, location
  @override
  String? get imageUrl;
  @override
  LocationPoint? get location;
  @override
  bool? get isRead;

  /// Create a copy of DeliveryMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryMessageImplCopyWith<_$DeliveryMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeliveryIssue _$DeliveryIssueFromJson(Map<String, dynamic> json) {
  return _DeliveryIssue.fromJson(json);
}

/// @nodoc
mixin _$DeliveryIssue {
  String get id => throw _privateConstructorUsedError;
  DeliveryIssueType get type => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  DateTime get reportedAt => throw _privateConstructorUsedError;
  IssueStatus get status => throw _privateConstructorUsedError;
  String? get reportedBy => throw _privateConstructorUsedError;
  String? get resolution => throw _privateConstructorUsedError;
  DateTime? get resolvedAt => throw _privateConstructorUsedError;
  String? get resolvedBy => throw _privateConstructorUsedError;
  List<String>? get attachments => throw _privateConstructorUsedError;

  /// Serializes this DeliveryIssue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeliveryIssue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeliveryIssueCopyWith<DeliveryIssue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryIssueCopyWith<$Res> {
  factory $DeliveryIssueCopyWith(
          DeliveryIssue value, $Res Function(DeliveryIssue) then) =
      _$DeliveryIssueCopyWithImpl<$Res, DeliveryIssue>;
  @useResult
  $Res call(
      {String id,
      DeliveryIssueType type,
      String description,
      DateTime reportedAt,
      IssueStatus status,
      String? reportedBy,
      String? resolution,
      DateTime? resolvedAt,
      String? resolvedBy,
      List<String>? attachments});
}

/// @nodoc
class _$DeliveryIssueCopyWithImpl<$Res, $Val extends DeliveryIssue>
    implements $DeliveryIssueCopyWith<$Res> {
  _$DeliveryIssueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeliveryIssue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? description = null,
    Object? reportedAt = null,
    Object? status = null,
    Object? reportedBy = freezed,
    Object? resolution = freezed,
    Object? resolvedAt = freezed,
    Object? resolvedBy = freezed,
    Object? attachments = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as DeliveryIssueType,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      reportedAt: null == reportedAt
          ? _value.reportedAt
          : reportedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as IssueStatus,
      reportedBy: freezed == reportedBy
          ? _value.reportedBy
          : reportedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolvedBy: freezed == resolvedBy
          ? _value.resolvedBy
          : resolvedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      attachments: freezed == attachments
          ? _value.attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeliveryIssueImplCopyWith<$Res>
    implements $DeliveryIssueCopyWith<$Res> {
  factory _$$DeliveryIssueImplCopyWith(
          _$DeliveryIssueImpl value, $Res Function(_$DeliveryIssueImpl) then) =
      __$$DeliveryIssueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      DeliveryIssueType type,
      String description,
      DateTime reportedAt,
      IssueStatus status,
      String? reportedBy,
      String? resolution,
      DateTime? resolvedAt,
      String? resolvedBy,
      List<String>? attachments});
}

/// @nodoc
class __$$DeliveryIssueImplCopyWithImpl<$Res>
    extends _$DeliveryIssueCopyWithImpl<$Res, _$DeliveryIssueImpl>
    implements _$$DeliveryIssueImplCopyWith<$Res> {
  __$$DeliveryIssueImplCopyWithImpl(
      _$DeliveryIssueImpl _value, $Res Function(_$DeliveryIssueImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeliveryIssue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? description = null,
    Object? reportedAt = null,
    Object? status = null,
    Object? reportedBy = freezed,
    Object? resolution = freezed,
    Object? resolvedAt = freezed,
    Object? resolvedBy = freezed,
    Object? attachments = freezed,
  }) {
    return _then(_$DeliveryIssueImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as DeliveryIssueType,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      reportedAt: null == reportedAt
          ? _value.reportedAt
          : reportedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as IssueStatus,
      reportedBy: freezed == reportedBy
          ? _value.reportedBy
          : reportedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolvedBy: freezed == resolvedBy
          ? _value.resolvedBy
          : resolvedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      attachments: freezed == attachments
          ? _value._attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryIssueImpl implements _DeliveryIssue {
  const _$DeliveryIssueImpl(
      {required this.id,
      required this.type,
      required this.description,
      required this.reportedAt,
      required this.status,
      this.reportedBy,
      this.resolution,
      this.resolvedAt,
      this.resolvedBy,
      final List<String>? attachments})
      : _attachments = attachments;

  factory _$DeliveryIssueImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryIssueImplFromJson(json);

  @override
  final String id;
  @override
  final DeliveryIssueType type;
  @override
  final String description;
  @override
  final DateTime reportedAt;
  @override
  final IssueStatus status;
  @override
  final String? reportedBy;
  @override
  final String? resolution;
  @override
  final DateTime? resolvedAt;
  @override
  final String? resolvedBy;
  final List<String>? _attachments;
  @override
  List<String>? get attachments {
    final value = _attachments;
    if (value == null) return null;
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'DeliveryIssue(id: $id, type: $type, description: $description, reportedAt: $reportedAt, status: $status, reportedBy: $reportedBy, resolution: $resolution, resolvedAt: $resolvedAt, resolvedBy: $resolvedBy, attachments: $attachments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryIssueImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.reportedAt, reportedAt) ||
                other.reportedAt == reportedAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.reportedBy, reportedBy) ||
                other.reportedBy == reportedBy) &&
            (identical(other.resolution, resolution) ||
                other.resolution == resolution) &&
            (identical(other.resolvedAt, resolvedAt) ||
                other.resolvedAt == resolvedAt) &&
            (identical(other.resolvedBy, resolvedBy) ||
                other.resolvedBy == resolvedBy) &&
            const DeepCollectionEquality()
                .equals(other._attachments, _attachments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      type,
      description,
      reportedAt,
      status,
      reportedBy,
      resolution,
      resolvedAt,
      resolvedBy,
      const DeepCollectionEquality().hash(_attachments));

  /// Create a copy of DeliveryIssue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryIssueImplCopyWith<_$DeliveryIssueImpl> get copyWith =>
      __$$DeliveryIssueImplCopyWithImpl<_$DeliveryIssueImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryIssueImplToJson(
      this,
    );
  }
}

abstract class _DeliveryIssue implements DeliveryIssue {
  const factory _DeliveryIssue(
      {required final String id,
      required final DeliveryIssueType type,
      required final String description,
      required final DateTime reportedAt,
      required final IssueStatus status,
      final String? reportedBy,
      final String? resolution,
      final DateTime? resolvedAt,
      final String? resolvedBy,
      final List<String>? attachments}) = _$DeliveryIssueImpl;

  factory _DeliveryIssue.fromJson(Map<String, dynamic> json) =
      _$DeliveryIssueImpl.fromJson;

  @override
  String get id;
  @override
  DeliveryIssueType get type;
  @override
  String get description;
  @override
  DateTime get reportedAt;
  @override
  IssueStatus get status;
  @override
  String? get reportedBy;
  @override
  String? get resolution;
  @override
  DateTime? get resolvedAt;
  @override
  String? get resolvedBy;
  @override
  List<String>? get attachments;

  /// Create a copy of DeliveryIssue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryIssueImplCopyWith<_$DeliveryIssueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
