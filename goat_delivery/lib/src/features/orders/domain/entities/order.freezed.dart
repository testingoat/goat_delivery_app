// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Order _$OrderFromJson(Map<String, dynamic> json) {
  return _Order.fromJson(json);
}

/// @nodoc
mixin _$Order {
  String get id => throw _privateConstructorUsedError;
  String get customerId => throw _privateConstructorUsedError;
  String get customerName => throw _privateConstructorUsedError;
  String get customerPhone => throw _privateConstructorUsedError;
  OrderStatus get status => throw _privateConstructorUsedError;
  List<OrderItem> get items => throw _privateConstructorUsedError;
  DeliveryAddress get deliveryAddress => throw _privateConstructorUsedError;
  PaymentInfo get paymentInfo => throw _privateConstructorUsedError;
  double get subtotal => throw _privateConstructorUsedError;
  double get deliveryFee => throw _privateConstructorUsedError;
  double get tax => throw _privateConstructorUsedError;
  double get total => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  DateTime get createdAt =>
      throw _privateConstructorUsedError; // Driver Assignment
  String? get driverId => throw _privateConstructorUsedError;
  String? get driverName => throw _privateConstructorUsedError;
  String? get driverPhone => throw _privateConstructorUsedError;
  DateTime? get driverAssignedAt =>
      throw _privateConstructorUsedError; // Delivery Tracking
  DateTime? get estimatedDeliveryTime => throw _privateConstructorUsedError;
  DateTime? get actualDeliveryTime => throw _privateConstructorUsedError;
  List<OrderStatusUpdate>? get statusUpdates =>
      throw _privateConstructorUsedError;
  DeliveryLocation? get currentLocation =>
      throw _privateConstructorUsedError; // Special Instructions
  String? get specialInstructions => throw _privateConstructorUsedError;
  String? get deliveryNotes =>
      throw _privateConstructorUsedError; // Ratings & Feedback
  double? get customerRating => throw _privateConstructorUsedError;
  String? get customerFeedback => throw _privateConstructorUsedError;
  double? get driverRating => throw _privateConstructorUsedError;
  String? get driverFeedback => throw _privateConstructorUsedError; // Metadata
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  String? get orderSource =>
      throw _privateConstructorUsedError; // app, web, phone
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderCopyWith<Order> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderCopyWith<$Res> {
  factory $OrderCopyWith(Order value, $Res Function(Order) then) =
      _$OrderCopyWithImpl<$Res, Order>;
  @useResult
  $Res call(
      {String id,
      String customerId,
      String customerName,
      String customerPhone,
      OrderStatus status,
      List<OrderItem> items,
      DeliveryAddress deliveryAddress,
      PaymentInfo paymentInfo,
      double subtotal,
      double deliveryFee,
      double tax,
      double total,
      String currency,
      DateTime createdAt,
      String? driverId,
      String? driverName,
      String? driverPhone,
      DateTime? driverAssignedAt,
      DateTime? estimatedDeliveryTime,
      DateTime? actualDeliveryTime,
      List<OrderStatusUpdate>? statusUpdates,
      DeliveryLocation? currentLocation,
      String? specialInstructions,
      String? deliveryNotes,
      double? customerRating,
      String? customerFeedback,
      double? driverRating,
      String? driverFeedback,
      DateTime? updatedAt,
      String? orderSource,
      Map<String, dynamic>? metadata});

  $DeliveryAddressCopyWith<$Res> get deliveryAddress;
  $PaymentInfoCopyWith<$Res> get paymentInfo;
  $DeliveryLocationCopyWith<$Res>? get currentLocation;
}

/// @nodoc
class _$OrderCopyWithImpl<$Res, $Val extends Order>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? customerName = null,
    Object? customerPhone = null,
    Object? status = null,
    Object? items = null,
    Object? deliveryAddress = null,
    Object? paymentInfo = null,
    Object? subtotal = null,
    Object? deliveryFee = null,
    Object? tax = null,
    Object? total = null,
    Object? currency = null,
    Object? createdAt = null,
    Object? driverId = freezed,
    Object? driverName = freezed,
    Object? driverPhone = freezed,
    Object? driverAssignedAt = freezed,
    Object? estimatedDeliveryTime = freezed,
    Object? actualDeliveryTime = freezed,
    Object? statusUpdates = freezed,
    Object? currentLocation = freezed,
    Object? specialInstructions = freezed,
    Object? deliveryNotes = freezed,
    Object? customerRating = freezed,
    Object? customerFeedback = freezed,
    Object? driverRating = freezed,
    Object? driverFeedback = freezed,
    Object? updatedAt = freezed,
    Object? orderSource = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      customerName: null == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String,
      customerPhone: null == customerPhone
          ? _value.customerPhone
          : customerPhone // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OrderStatus,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<OrderItem>,
      deliveryAddress: null == deliveryAddress
          ? _value.deliveryAddress
          : deliveryAddress // ignore: cast_nullable_to_non_nullable
              as DeliveryAddress,
      paymentInfo: null == paymentInfo
          ? _value.paymentInfo
          : paymentInfo // ignore: cast_nullable_to_non_nullable
              as PaymentInfo,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      deliveryFee: null == deliveryFee
          ? _value.deliveryFee
          : deliveryFee // ignore: cast_nullable_to_non_nullable
              as double,
      tax: null == tax
          ? _value.tax
          : tax // ignore: cast_nullable_to_non_nullable
              as double,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      driverId: freezed == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String?,
      driverName: freezed == driverName
          ? _value.driverName
          : driverName // ignore: cast_nullable_to_non_nullable
              as String?,
      driverPhone: freezed == driverPhone
          ? _value.driverPhone
          : driverPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      driverAssignedAt: freezed == driverAssignedAt
          ? _value.driverAssignedAt
          : driverAssignedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      estimatedDeliveryTime: freezed == estimatedDeliveryTime
          ? _value.estimatedDeliveryTime
          : estimatedDeliveryTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      actualDeliveryTime: freezed == actualDeliveryTime
          ? _value.actualDeliveryTime
          : actualDeliveryTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      statusUpdates: freezed == statusUpdates
          ? _value.statusUpdates
          : statusUpdates // ignore: cast_nullable_to_non_nullable
              as List<OrderStatusUpdate>?,
      currentLocation: freezed == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as DeliveryLocation?,
      specialInstructions: freezed == specialInstructions
          ? _value.specialInstructions
          : specialInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryNotes: freezed == deliveryNotes
          ? _value.deliveryNotes
          : deliveryNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      customerRating: freezed == customerRating
          ? _value.customerRating
          : customerRating // ignore: cast_nullable_to_non_nullable
              as double?,
      customerFeedback: freezed == customerFeedback
          ? _value.customerFeedback
          : customerFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      driverRating: freezed == driverRating
          ? _value.driverRating
          : driverRating // ignore: cast_nullable_to_non_nullable
              as double?,
      driverFeedback: freezed == driverFeedback
          ? _value.driverFeedback
          : driverFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      orderSource: freezed == orderSource
          ? _value.orderSource
          : orderSource // ignore: cast_nullable_to_non_nullable
              as String?,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeliveryAddressCopyWith<$Res> get deliveryAddress {
    return $DeliveryAddressCopyWith<$Res>(_value.deliveryAddress, (value) {
      return _then(_value.copyWith(deliveryAddress: value) as $Val);
    });
  }

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentInfoCopyWith<$Res> get paymentInfo {
    return $PaymentInfoCopyWith<$Res>(_value.paymentInfo, (value) {
      return _then(_value.copyWith(paymentInfo: value) as $Val);
    });
  }

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeliveryLocationCopyWith<$Res>? get currentLocation {
    if (_value.currentLocation == null) {
      return null;
    }

    return $DeliveryLocationCopyWith<$Res>(_value.currentLocation!, (value) {
      return _then(_value.copyWith(currentLocation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OrderImplCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$$OrderImplCopyWith(
          _$OrderImpl value, $Res Function(_$OrderImpl) then) =
      __$$OrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String customerId,
      String customerName,
      String customerPhone,
      OrderStatus status,
      List<OrderItem> items,
      DeliveryAddress deliveryAddress,
      PaymentInfo paymentInfo,
      double subtotal,
      double deliveryFee,
      double tax,
      double total,
      String currency,
      DateTime createdAt,
      String? driverId,
      String? driverName,
      String? driverPhone,
      DateTime? driverAssignedAt,
      DateTime? estimatedDeliveryTime,
      DateTime? actualDeliveryTime,
      List<OrderStatusUpdate>? statusUpdates,
      DeliveryLocation? currentLocation,
      String? specialInstructions,
      String? deliveryNotes,
      double? customerRating,
      String? customerFeedback,
      double? driverRating,
      String? driverFeedback,
      DateTime? updatedAt,
      String? orderSource,
      Map<String, dynamic>? metadata});

  @override
  $DeliveryAddressCopyWith<$Res> get deliveryAddress;
  @override
  $PaymentInfoCopyWith<$Res> get paymentInfo;
  @override
  $DeliveryLocationCopyWith<$Res>? get currentLocation;
}

/// @nodoc
class __$$OrderImplCopyWithImpl<$Res>
    extends _$OrderCopyWithImpl<$Res, _$OrderImpl>
    implements _$$OrderImplCopyWith<$Res> {
  __$$OrderImplCopyWithImpl(
      _$OrderImpl _value, $Res Function(_$OrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? customerName = null,
    Object? customerPhone = null,
    Object? status = null,
    Object? items = null,
    Object? deliveryAddress = null,
    Object? paymentInfo = null,
    Object? subtotal = null,
    Object? deliveryFee = null,
    Object? tax = null,
    Object? total = null,
    Object? currency = null,
    Object? createdAt = null,
    Object? driverId = freezed,
    Object? driverName = freezed,
    Object? driverPhone = freezed,
    Object? driverAssignedAt = freezed,
    Object? estimatedDeliveryTime = freezed,
    Object? actualDeliveryTime = freezed,
    Object? statusUpdates = freezed,
    Object? currentLocation = freezed,
    Object? specialInstructions = freezed,
    Object? deliveryNotes = freezed,
    Object? customerRating = freezed,
    Object? customerFeedback = freezed,
    Object? driverRating = freezed,
    Object? driverFeedback = freezed,
    Object? updatedAt = freezed,
    Object? orderSource = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_$OrderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      customerName: null == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String,
      customerPhone: null == customerPhone
          ? _value.customerPhone
          : customerPhone // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OrderStatus,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<OrderItem>,
      deliveryAddress: null == deliveryAddress
          ? _value.deliveryAddress
          : deliveryAddress // ignore: cast_nullable_to_non_nullable
              as DeliveryAddress,
      paymentInfo: null == paymentInfo
          ? _value.paymentInfo
          : paymentInfo // ignore: cast_nullable_to_non_nullable
              as PaymentInfo,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      deliveryFee: null == deliveryFee
          ? _value.deliveryFee
          : deliveryFee // ignore: cast_nullable_to_non_nullable
              as double,
      tax: null == tax
          ? _value.tax
          : tax // ignore: cast_nullable_to_non_nullable
              as double,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      driverId: freezed == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String?,
      driverName: freezed == driverName
          ? _value.driverName
          : driverName // ignore: cast_nullable_to_non_nullable
              as String?,
      driverPhone: freezed == driverPhone
          ? _value.driverPhone
          : driverPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      driverAssignedAt: freezed == driverAssignedAt
          ? _value.driverAssignedAt
          : driverAssignedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      estimatedDeliveryTime: freezed == estimatedDeliveryTime
          ? _value.estimatedDeliveryTime
          : estimatedDeliveryTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      actualDeliveryTime: freezed == actualDeliveryTime
          ? _value.actualDeliveryTime
          : actualDeliveryTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      statusUpdates: freezed == statusUpdates
          ? _value._statusUpdates
          : statusUpdates // ignore: cast_nullable_to_non_nullable
              as List<OrderStatusUpdate>?,
      currentLocation: freezed == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as DeliveryLocation?,
      specialInstructions: freezed == specialInstructions
          ? _value.specialInstructions
          : specialInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryNotes: freezed == deliveryNotes
          ? _value.deliveryNotes
          : deliveryNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      customerRating: freezed == customerRating
          ? _value.customerRating
          : customerRating // ignore: cast_nullable_to_non_nullable
              as double?,
      customerFeedback: freezed == customerFeedback
          ? _value.customerFeedback
          : customerFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      driverRating: freezed == driverRating
          ? _value.driverRating
          : driverRating // ignore: cast_nullable_to_non_nullable
              as double?,
      driverFeedback: freezed == driverFeedback
          ? _value.driverFeedback
          : driverFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      orderSource: freezed == orderSource
          ? _value.orderSource
          : orderSource // ignore: cast_nullable_to_non_nullable
              as String?,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderImpl implements _Order {
  const _$OrderImpl(
      {required this.id,
      required this.customerId,
      required this.customerName,
      required this.customerPhone,
      required this.status,
      required final List<OrderItem> items,
      required this.deliveryAddress,
      required this.paymentInfo,
      required this.subtotal,
      required this.deliveryFee,
      required this.tax,
      required this.total,
      required this.currency,
      required this.createdAt,
      this.driverId,
      this.driverName,
      this.driverPhone,
      this.driverAssignedAt,
      this.estimatedDeliveryTime,
      this.actualDeliveryTime,
      final List<OrderStatusUpdate>? statusUpdates,
      this.currentLocation,
      this.specialInstructions,
      this.deliveryNotes,
      this.customerRating,
      this.customerFeedback,
      this.driverRating,
      this.driverFeedback,
      this.updatedAt,
      this.orderSource,
      final Map<String, dynamic>? metadata})
      : _items = items,
        _statusUpdates = statusUpdates,
        _metadata = metadata;

  factory _$OrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderImplFromJson(json);

  @override
  final String id;
  @override
  final String customerId;
  @override
  final String customerName;
  @override
  final String customerPhone;
  @override
  final OrderStatus status;
  final List<OrderItem> _items;
  @override
  List<OrderItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final DeliveryAddress deliveryAddress;
  @override
  final PaymentInfo paymentInfo;
  @override
  final double subtotal;
  @override
  final double deliveryFee;
  @override
  final double tax;
  @override
  final double total;
  @override
  final String currency;
  @override
  final DateTime createdAt;
// Driver Assignment
  @override
  final String? driverId;
  @override
  final String? driverName;
  @override
  final String? driverPhone;
  @override
  final DateTime? driverAssignedAt;
// Delivery Tracking
  @override
  final DateTime? estimatedDeliveryTime;
  @override
  final DateTime? actualDeliveryTime;
  final List<OrderStatusUpdate>? _statusUpdates;
  @override
  List<OrderStatusUpdate>? get statusUpdates {
    final value = _statusUpdates;
    if (value == null) return null;
    if (_statusUpdates is EqualUnmodifiableListView) return _statusUpdates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final DeliveryLocation? currentLocation;
// Special Instructions
  @override
  final String? specialInstructions;
  @override
  final String? deliveryNotes;
// Ratings & Feedback
  @override
  final double? customerRating;
  @override
  final String? customerFeedback;
  @override
  final double? driverRating;
  @override
  final String? driverFeedback;
// Metadata
  @override
  final DateTime? updatedAt;
  @override
  final String? orderSource;
// app, web, phone
  final Map<String, dynamic>? _metadata;
// app, web, phone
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
    return 'Order(id: $id, customerId: $customerId, customerName: $customerName, customerPhone: $customerPhone, status: $status, items: $items, deliveryAddress: $deliveryAddress, paymentInfo: $paymentInfo, subtotal: $subtotal, deliveryFee: $deliveryFee, tax: $tax, total: $total, currency: $currency, createdAt: $createdAt, driverId: $driverId, driverName: $driverName, driverPhone: $driverPhone, driverAssignedAt: $driverAssignedAt, estimatedDeliveryTime: $estimatedDeliveryTime, actualDeliveryTime: $actualDeliveryTime, statusUpdates: $statusUpdates, currentLocation: $currentLocation, specialInstructions: $specialInstructions, deliveryNotes: $deliveryNotes, customerRating: $customerRating, customerFeedback: $customerFeedback, driverRating: $driverRating, driverFeedback: $driverFeedback, updatedAt: $updatedAt, orderSource: $orderSource, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.customerPhone, customerPhone) ||
                other.customerPhone == customerPhone) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.deliveryAddress, deliveryAddress) ||
                other.deliveryAddress == deliveryAddress) &&
            (identical(other.paymentInfo, paymentInfo) ||
                other.paymentInfo == paymentInfo) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.deliveryFee, deliveryFee) ||
                other.deliveryFee == deliveryFee) &&
            (identical(other.tax, tax) || other.tax == tax) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.driverName, driverName) ||
                other.driverName == driverName) &&
            (identical(other.driverPhone, driverPhone) ||
                other.driverPhone == driverPhone) &&
            (identical(other.driverAssignedAt, driverAssignedAt) ||
                other.driverAssignedAt == driverAssignedAt) &&
            (identical(other.estimatedDeliveryTime, estimatedDeliveryTime) ||
                other.estimatedDeliveryTime == estimatedDeliveryTime) &&
            (identical(other.actualDeliveryTime, actualDeliveryTime) ||
                other.actualDeliveryTime == actualDeliveryTime) &&
            const DeepCollectionEquality()
                .equals(other._statusUpdates, _statusUpdates) &&
            (identical(other.currentLocation, currentLocation) ||
                other.currentLocation == currentLocation) &&
            (identical(other.specialInstructions, specialInstructions) ||
                other.specialInstructions == specialInstructions) &&
            (identical(other.deliveryNotes, deliveryNotes) ||
                other.deliveryNotes == deliveryNotes) &&
            (identical(other.customerRating, customerRating) ||
                other.customerRating == customerRating) &&
            (identical(other.customerFeedback, customerFeedback) ||
                other.customerFeedback == customerFeedback) &&
            (identical(other.driverRating, driverRating) ||
                other.driverRating == driverRating) &&
            (identical(other.driverFeedback, driverFeedback) ||
                other.driverFeedback == driverFeedback) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.orderSource, orderSource) ||
                other.orderSource == orderSource) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        customerId,
        customerName,
        customerPhone,
        status,
        const DeepCollectionEquality().hash(_items),
        deliveryAddress,
        paymentInfo,
        subtotal,
        deliveryFee,
        tax,
        total,
        currency,
        createdAt,
        driverId,
        driverName,
        driverPhone,
        driverAssignedAt,
        estimatedDeliveryTime,
        actualDeliveryTime,
        const DeepCollectionEquality().hash(_statusUpdates),
        currentLocation,
        specialInstructions,
        deliveryNotes,
        customerRating,
        customerFeedback,
        driverRating,
        driverFeedback,
        updatedAt,
        orderSource,
        const DeepCollectionEquality().hash(_metadata)
      ]);

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderImplCopyWith<_$OrderImpl> get copyWith =>
      __$$OrderImplCopyWithImpl<_$OrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderImplToJson(
      this,
    );
  }
}

abstract class _Order implements Order {
  const factory _Order(
      {required final String id,
      required final String customerId,
      required final String customerName,
      required final String customerPhone,
      required final OrderStatus status,
      required final List<OrderItem> items,
      required final DeliveryAddress deliveryAddress,
      required final PaymentInfo paymentInfo,
      required final double subtotal,
      required final double deliveryFee,
      required final double tax,
      required final double total,
      required final String currency,
      required final DateTime createdAt,
      final String? driverId,
      final String? driverName,
      final String? driverPhone,
      final DateTime? driverAssignedAt,
      final DateTime? estimatedDeliveryTime,
      final DateTime? actualDeliveryTime,
      final List<OrderStatusUpdate>? statusUpdates,
      final DeliveryLocation? currentLocation,
      final String? specialInstructions,
      final String? deliveryNotes,
      final double? customerRating,
      final String? customerFeedback,
      final double? driverRating,
      final String? driverFeedback,
      final DateTime? updatedAt,
      final String? orderSource,
      final Map<String, dynamic>? metadata}) = _$OrderImpl;

  factory _Order.fromJson(Map<String, dynamic> json) = _$OrderImpl.fromJson;

  @override
  String get id;
  @override
  String get customerId;
  @override
  String get customerName;
  @override
  String get customerPhone;
  @override
  OrderStatus get status;
  @override
  List<OrderItem> get items;
  @override
  DeliveryAddress get deliveryAddress;
  @override
  PaymentInfo get paymentInfo;
  @override
  double get subtotal;
  @override
  double get deliveryFee;
  @override
  double get tax;
  @override
  double get total;
  @override
  String get currency;
  @override
  DateTime get createdAt; // Driver Assignment
  @override
  String? get driverId;
  @override
  String? get driverName;
  @override
  String? get driverPhone;
  @override
  DateTime? get driverAssignedAt; // Delivery Tracking
  @override
  DateTime? get estimatedDeliveryTime;
  @override
  DateTime? get actualDeliveryTime;
  @override
  List<OrderStatusUpdate>? get statusUpdates;
  @override
  DeliveryLocation? get currentLocation; // Special Instructions
  @override
  String? get specialInstructions;
  @override
  String? get deliveryNotes; // Ratings & Feedback
  @override
  double? get customerRating;
  @override
  String? get customerFeedback;
  @override
  double? get driverRating;
  @override
  String? get driverFeedback; // Metadata
  @override
  DateTime? get updatedAt;
  @override
  String? get orderSource; // app, web, phone
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderImplCopyWith<_$OrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderItem _$OrderItemFromJson(Map<String, dynamic> json) {
  return _OrderItem.fromJson(json);
}

/// @nodoc
mixin _$OrderItem {
  String get productId => throw _privateConstructorUsedError;
  String get productName => throw _privateConstructorUsedError;
  String get productImage => throw _privateConstructorUsedError;
  double get unitPrice => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  double get totalPrice =>
      throw _privateConstructorUsedError; // Product details at time of order
  String? get productDescription => throw _privateConstructorUsedError;
  String? get sellerId => throw _privateConstructorUsedError;
  String? get sellerName => throw _privateConstructorUsedError;
  String? get breed => throw _privateConstructorUsedError;
  String? get cutType => throw _privateConstructorUsedError; // Special requests
  String? get specialRequests => throw _privateConstructorUsedError;
  String? get processingInstructions =>
      throw _privateConstructorUsedError; // Status
  OrderItemStatus? get status => throw _privateConstructorUsedError;
  String? get statusNote => throw _privateConstructorUsedError;

  /// Serializes this OrderItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OrderItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderItemCopyWith<OrderItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderItemCopyWith<$Res> {
  factory $OrderItemCopyWith(OrderItem value, $Res Function(OrderItem) then) =
      _$OrderItemCopyWithImpl<$Res, OrderItem>;
  @useResult
  $Res call(
      {String productId,
      String productName,
      String productImage,
      double unitPrice,
      double quantity,
      String unit,
      double totalPrice,
      String? productDescription,
      String? sellerId,
      String? sellerName,
      String? breed,
      String? cutType,
      String? specialRequests,
      String? processingInstructions,
      OrderItemStatus? status,
      String? statusNote});
}

/// @nodoc
class _$OrderItemCopyWithImpl<$Res, $Val extends OrderItem>
    implements $OrderItemCopyWith<$Res> {
  _$OrderItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? productImage = null,
    Object? unitPrice = null,
    Object? quantity = null,
    Object? unit = null,
    Object? totalPrice = null,
    Object? productDescription = freezed,
    Object? sellerId = freezed,
    Object? sellerName = freezed,
    Object? breed = freezed,
    Object? cutType = freezed,
    Object? specialRequests = freezed,
    Object? processingInstructions = freezed,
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
      productImage: null == productImage
          ? _value.productImage
          : productImage // ignore: cast_nullable_to_non_nullable
              as String,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      totalPrice: null == totalPrice
          ? _value.totalPrice
          : totalPrice // ignore: cast_nullable_to_non_nullable
              as double,
      productDescription: freezed == productDescription
          ? _value.productDescription
          : productDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerId: freezed == sellerId
          ? _value.sellerId
          : sellerId // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerName: freezed == sellerName
          ? _value.sellerName
          : sellerName // ignore: cast_nullable_to_non_nullable
              as String?,
      breed: freezed == breed
          ? _value.breed
          : breed // ignore: cast_nullable_to_non_nullable
              as String?,
      cutType: freezed == cutType
          ? _value.cutType
          : cutType // ignore: cast_nullable_to_non_nullable
              as String?,
      specialRequests: freezed == specialRequests
          ? _value.specialRequests
          : specialRequests // ignore: cast_nullable_to_non_nullable
              as String?,
      processingInstructions: freezed == processingInstructions
          ? _value.processingInstructions
          : processingInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OrderItemStatus?,
      statusNote: freezed == statusNote
          ? _value.statusNote
          : statusNote // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderItemImplCopyWith<$Res>
    implements $OrderItemCopyWith<$Res> {
  factory _$$OrderItemImplCopyWith(
          _$OrderItemImpl value, $Res Function(_$OrderItemImpl) then) =
      __$$OrderItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String productId,
      String productName,
      String productImage,
      double unitPrice,
      double quantity,
      String unit,
      double totalPrice,
      String? productDescription,
      String? sellerId,
      String? sellerName,
      String? breed,
      String? cutType,
      String? specialRequests,
      String? processingInstructions,
      OrderItemStatus? status,
      String? statusNote});
}

/// @nodoc
class __$$OrderItemImplCopyWithImpl<$Res>
    extends _$OrderItemCopyWithImpl<$Res, _$OrderItemImpl>
    implements _$$OrderItemImplCopyWith<$Res> {
  __$$OrderItemImplCopyWithImpl(
      _$OrderItemImpl _value, $Res Function(_$OrderItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productId = null,
    Object? productName = null,
    Object? productImage = null,
    Object? unitPrice = null,
    Object? quantity = null,
    Object? unit = null,
    Object? totalPrice = null,
    Object? productDescription = freezed,
    Object? sellerId = freezed,
    Object? sellerName = freezed,
    Object? breed = freezed,
    Object? cutType = freezed,
    Object? specialRequests = freezed,
    Object? processingInstructions = freezed,
    Object? status = freezed,
    Object? statusNote = freezed,
  }) {
    return _then(_$OrderItemImpl(
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      productImage: null == productImage
          ? _value.productImage
          : productImage // ignore: cast_nullable_to_non_nullable
              as String,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      totalPrice: null == totalPrice
          ? _value.totalPrice
          : totalPrice // ignore: cast_nullable_to_non_nullable
              as double,
      productDescription: freezed == productDescription
          ? _value.productDescription
          : productDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerId: freezed == sellerId
          ? _value.sellerId
          : sellerId // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerName: freezed == sellerName
          ? _value.sellerName
          : sellerName // ignore: cast_nullable_to_non_nullable
              as String?,
      breed: freezed == breed
          ? _value.breed
          : breed // ignore: cast_nullable_to_non_nullable
              as String?,
      cutType: freezed == cutType
          ? _value.cutType
          : cutType // ignore: cast_nullable_to_non_nullable
              as String?,
      specialRequests: freezed == specialRequests
          ? _value.specialRequests
          : specialRequests // ignore: cast_nullable_to_non_nullable
              as String?,
      processingInstructions: freezed == processingInstructions
          ? _value.processingInstructions
          : processingInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OrderItemStatus?,
      statusNote: freezed == statusNote
          ? _value.statusNote
          : statusNote // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderItemImpl implements _OrderItem {
  const _$OrderItemImpl(
      {required this.productId,
      required this.productName,
      required this.productImage,
      required this.unitPrice,
      required this.quantity,
      required this.unit,
      required this.totalPrice,
      this.productDescription,
      this.sellerId,
      this.sellerName,
      this.breed,
      this.cutType,
      this.specialRequests,
      this.processingInstructions,
      this.status,
      this.statusNote});

  factory _$OrderItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderItemImplFromJson(json);

  @override
  final String productId;
  @override
  final String productName;
  @override
  final String productImage;
  @override
  final double unitPrice;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final double totalPrice;
// Product details at time of order
  @override
  final String? productDescription;
  @override
  final String? sellerId;
  @override
  final String? sellerName;
  @override
  final String? breed;
  @override
  final String? cutType;
// Special requests
  @override
  final String? specialRequests;
  @override
  final String? processingInstructions;
// Status
  @override
  final OrderItemStatus? status;
  @override
  final String? statusNote;

  @override
  String toString() {
    return 'OrderItem(productId: $productId, productName: $productName, productImage: $productImage, unitPrice: $unitPrice, quantity: $quantity, unit: $unit, totalPrice: $totalPrice, productDescription: $productDescription, sellerId: $sellerId, sellerName: $sellerName, breed: $breed, cutType: $cutType, specialRequests: $specialRequests, processingInstructions: $processingInstructions, status: $status, statusNote: $statusNote)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderItemImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productImage, productImage) ||
                other.productImage == productImage) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.totalPrice, totalPrice) ||
                other.totalPrice == totalPrice) &&
            (identical(other.productDescription, productDescription) ||
                other.productDescription == productDescription) &&
            (identical(other.sellerId, sellerId) ||
                other.sellerId == sellerId) &&
            (identical(other.sellerName, sellerName) ||
                other.sellerName == sellerName) &&
            (identical(other.breed, breed) || other.breed == breed) &&
            (identical(other.cutType, cutType) || other.cutType == cutType) &&
            (identical(other.specialRequests, specialRequests) ||
                other.specialRequests == specialRequests) &&
            (identical(other.processingInstructions, processingInstructions) ||
                other.processingInstructions == processingInstructions) &&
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
      productImage,
      unitPrice,
      quantity,
      unit,
      totalPrice,
      productDescription,
      sellerId,
      sellerName,
      breed,
      cutType,
      specialRequests,
      processingInstructions,
      status,
      statusNote);

  /// Create a copy of OrderItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderItemImplCopyWith<_$OrderItemImpl> get copyWith =>
      __$$OrderItemImplCopyWithImpl<_$OrderItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderItemImplToJson(
      this,
    );
  }
}

abstract class _OrderItem implements OrderItem {
  const factory _OrderItem(
      {required final String productId,
      required final String productName,
      required final String productImage,
      required final double unitPrice,
      required final double quantity,
      required final String unit,
      required final double totalPrice,
      final String? productDescription,
      final String? sellerId,
      final String? sellerName,
      final String? breed,
      final String? cutType,
      final String? specialRequests,
      final String? processingInstructions,
      final OrderItemStatus? status,
      final String? statusNote}) = _$OrderItemImpl;

  factory _OrderItem.fromJson(Map<String, dynamic> json) =
      _$OrderItemImpl.fromJson;

  @override
  String get productId;
  @override
  String get productName;
  @override
  String get productImage;
  @override
  double get unitPrice;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  double get totalPrice; // Product details at time of order
  @override
  String? get productDescription;
  @override
  String? get sellerId;
  @override
  String? get sellerName;
  @override
  String? get breed;
  @override
  String? get cutType; // Special requests
  @override
  String? get specialRequests;
  @override
  String? get processingInstructions; // Status
  @override
  OrderItemStatus? get status;
  @override
  String? get statusNote;

  /// Create a copy of OrderItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderItemImplCopyWith<_$OrderItemImpl> get copyWith =>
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
  String? get buildingName => throw _privateConstructorUsedError;
  String? get floorNumber => throw _privateConstructorUsedError;
  String? get apartmentNumber => throw _privateConstructorUsedError;
  String? get contactPerson => throw _privateConstructorUsedError;
  String? get contactPhone => throw _privateConstructorUsedError;
  String? get deliveryInstructions => throw _privateConstructorUsedError;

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
      String? buildingName,
      String? floorNumber,
      String? apartmentNumber,
      String? contactPerson,
      String? contactPhone,
      String? deliveryInstructions});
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
    Object? buildingName = freezed,
    Object? floorNumber = freezed,
    Object? apartmentNumber = freezed,
    Object? contactPerson = freezed,
    Object? contactPhone = freezed,
    Object? deliveryInstructions = freezed,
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
      buildingName: freezed == buildingName
          ? _value.buildingName
          : buildingName // ignore: cast_nullable_to_non_nullable
              as String?,
      floorNumber: freezed == floorNumber
          ? _value.floorNumber
          : floorNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      apartmentNumber: freezed == apartmentNumber
          ? _value.apartmentNumber
          : apartmentNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      contactPerson: freezed == contactPerson
          ? _value.contactPerson
          : contactPerson // ignore: cast_nullable_to_non_nullable
              as String?,
      contactPhone: freezed == contactPhone
          ? _value.contactPhone
          : contactPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryInstructions: freezed == deliveryInstructions
          ? _value.deliveryInstructions
          : deliveryInstructions // ignore: cast_nullable_to_non_nullable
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
      String? buildingName,
      String? floorNumber,
      String? apartmentNumber,
      String? contactPerson,
      String? contactPhone,
      String? deliveryInstructions});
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
    Object? buildingName = freezed,
    Object? floorNumber = freezed,
    Object? apartmentNumber = freezed,
    Object? contactPerson = freezed,
    Object? contactPhone = freezed,
    Object? deliveryInstructions = freezed,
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
      buildingName: freezed == buildingName
          ? _value.buildingName
          : buildingName // ignore: cast_nullable_to_non_nullable
              as String?,
      floorNumber: freezed == floorNumber
          ? _value.floorNumber
          : floorNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      apartmentNumber: freezed == apartmentNumber
          ? _value.apartmentNumber
          : apartmentNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      contactPerson: freezed == contactPerson
          ? _value.contactPerson
          : contactPerson // ignore: cast_nullable_to_non_nullable
              as String?,
      contactPhone: freezed == contactPhone
          ? _value.contactPhone
          : contactPhone // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryInstructions: freezed == deliveryInstructions
          ? _value.deliveryInstructions
          : deliveryInstructions // ignore: cast_nullable_to_non_nullable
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
      this.buildingName,
      this.floorNumber,
      this.apartmentNumber,
      this.contactPerson,
      this.contactPhone,
      this.deliveryInstructions});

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
  final String? buildingName;
  @override
  final String? floorNumber;
  @override
  final String? apartmentNumber;
  @override
  final String? contactPerson;
  @override
  final String? contactPhone;
  @override
  final String? deliveryInstructions;

  @override
  String toString() {
    return 'DeliveryAddress(fullAddress: $fullAddress, city: $city, state: $state, zipCode: $zipCode, latitude: $latitude, longitude: $longitude, landmark: $landmark, buildingName: $buildingName, floorNumber: $floorNumber, apartmentNumber: $apartmentNumber, contactPerson: $contactPerson, contactPhone: $contactPhone, deliveryInstructions: $deliveryInstructions)';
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
            (identical(other.buildingName, buildingName) ||
                other.buildingName == buildingName) &&
            (identical(other.floorNumber, floorNumber) ||
                other.floorNumber == floorNumber) &&
            (identical(other.apartmentNumber, apartmentNumber) ||
                other.apartmentNumber == apartmentNumber) &&
            (identical(other.contactPerson, contactPerson) ||
                other.contactPerson == contactPerson) &&
            (identical(other.contactPhone, contactPhone) ||
                other.contactPhone == contactPhone) &&
            (identical(other.deliveryInstructions, deliveryInstructions) ||
                other.deliveryInstructions == deliveryInstructions));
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
      buildingName,
      floorNumber,
      apartmentNumber,
      contactPerson,
      contactPhone,
      deliveryInstructions);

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
      final String? buildingName,
      final String? floorNumber,
      final String? apartmentNumber,
      final String? contactPerson,
      final String? contactPhone,
      final String? deliveryInstructions}) = _$DeliveryAddressImpl;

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
  String? get buildingName;
  @override
  String? get floorNumber;
  @override
  String? get apartmentNumber;
  @override
  String? get contactPerson;
  @override
  String? get contactPhone;
  @override
  String? get deliveryInstructions;

  /// Create a copy of DeliveryAddress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryAddressImplCopyWith<_$DeliveryAddressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentInfo _$PaymentInfoFromJson(Map<String, dynamic> json) {
  return _PaymentInfo.fromJson(json);
}

/// @nodoc
mixin _$PaymentInfo {
  PaymentMethod get method => throw _privateConstructorUsedError;
  PaymentStatus get status => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String? get transactionId => throw _privateConstructorUsedError;
  String? get paymentGateway => throw _privateConstructorUsedError;
  DateTime? get paidAt => throw _privateConstructorUsedError;
  String? get failureReason =>
      throw _privateConstructorUsedError; // Card details (masked)
  String? get cardLast4 => throw _privateConstructorUsedError;
  String? get cardBrand => throw _privateConstructorUsedError; // UPI details
  String? get upiId =>
      throw _privateConstructorUsedError; // Bank transfer details
  String? get bankName => throw _privateConstructorUsedError;
  String? get accountNumber => throw _privateConstructorUsedError;

  /// Serializes this PaymentInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentInfoCopyWith<PaymentInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentInfoCopyWith<$Res> {
  factory $PaymentInfoCopyWith(
          PaymentInfo value, $Res Function(PaymentInfo) then) =
      _$PaymentInfoCopyWithImpl<$Res, PaymentInfo>;
  @useResult
  $Res call(
      {PaymentMethod method,
      PaymentStatus status,
      double amount,
      String currency,
      String? transactionId,
      String? paymentGateway,
      DateTime? paidAt,
      String? failureReason,
      String? cardLast4,
      String? cardBrand,
      String? upiId,
      String? bankName,
      String? accountNumber});
}

/// @nodoc
class _$PaymentInfoCopyWithImpl<$Res, $Val extends PaymentInfo>
    implements $PaymentInfoCopyWith<$Res> {
  _$PaymentInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? method = null,
    Object? status = null,
    Object? amount = null,
    Object? currency = null,
    Object? transactionId = freezed,
    Object? paymentGateway = freezed,
    Object? paidAt = freezed,
    Object? failureReason = freezed,
    Object? cardLast4 = freezed,
    Object? cardBrand = freezed,
    Object? upiId = freezed,
    Object? bankName = freezed,
    Object? accountNumber = freezed,
  }) {
    return _then(_value.copyWith(
      method: null == method
          ? _value.method
          : method // ignore: cast_nullable_to_non_nullable
              as PaymentMethod,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as PaymentStatus,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentGateway: freezed == paymentGateway
          ? _value.paymentGateway
          : paymentGateway // ignore: cast_nullable_to_non_nullable
              as String?,
      paidAt: freezed == paidAt
          ? _value.paidAt
          : paidAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      failureReason: freezed == failureReason
          ? _value.failureReason
          : failureReason // ignore: cast_nullable_to_non_nullable
              as String?,
      cardLast4: freezed == cardLast4
          ? _value.cardLast4
          : cardLast4 // ignore: cast_nullable_to_non_nullable
              as String?,
      cardBrand: freezed == cardBrand
          ? _value.cardBrand
          : cardBrand // ignore: cast_nullable_to_non_nullable
              as String?,
      upiId: freezed == upiId
          ? _value.upiId
          : upiId // ignore: cast_nullable_to_non_nullable
              as String?,
      bankName: freezed == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String?,
      accountNumber: freezed == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentInfoImplCopyWith<$Res>
    implements $PaymentInfoCopyWith<$Res> {
  factory _$$PaymentInfoImplCopyWith(
          _$PaymentInfoImpl value, $Res Function(_$PaymentInfoImpl) then) =
      __$$PaymentInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {PaymentMethod method,
      PaymentStatus status,
      double amount,
      String currency,
      String? transactionId,
      String? paymentGateway,
      DateTime? paidAt,
      String? failureReason,
      String? cardLast4,
      String? cardBrand,
      String? upiId,
      String? bankName,
      String? accountNumber});
}

/// @nodoc
class __$$PaymentInfoImplCopyWithImpl<$Res>
    extends _$PaymentInfoCopyWithImpl<$Res, _$PaymentInfoImpl>
    implements _$$PaymentInfoImplCopyWith<$Res> {
  __$$PaymentInfoImplCopyWithImpl(
      _$PaymentInfoImpl _value, $Res Function(_$PaymentInfoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? method = null,
    Object? status = null,
    Object? amount = null,
    Object? currency = null,
    Object? transactionId = freezed,
    Object? paymentGateway = freezed,
    Object? paidAt = freezed,
    Object? failureReason = freezed,
    Object? cardLast4 = freezed,
    Object? cardBrand = freezed,
    Object? upiId = freezed,
    Object? bankName = freezed,
    Object? accountNumber = freezed,
  }) {
    return _then(_$PaymentInfoImpl(
      method: null == method
          ? _value.method
          : method // ignore: cast_nullable_to_non_nullable
              as PaymentMethod,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as PaymentStatus,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      transactionId: freezed == transactionId
          ? _value.transactionId
          : transactionId // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentGateway: freezed == paymentGateway
          ? _value.paymentGateway
          : paymentGateway // ignore: cast_nullable_to_non_nullable
              as String?,
      paidAt: freezed == paidAt
          ? _value.paidAt
          : paidAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      failureReason: freezed == failureReason
          ? _value.failureReason
          : failureReason // ignore: cast_nullable_to_non_nullable
              as String?,
      cardLast4: freezed == cardLast4
          ? _value.cardLast4
          : cardLast4 // ignore: cast_nullable_to_non_nullable
              as String?,
      cardBrand: freezed == cardBrand
          ? _value.cardBrand
          : cardBrand // ignore: cast_nullable_to_non_nullable
              as String?,
      upiId: freezed == upiId
          ? _value.upiId
          : upiId // ignore: cast_nullable_to_non_nullable
              as String?,
      bankName: freezed == bankName
          ? _value.bankName
          : bankName // ignore: cast_nullable_to_non_nullable
              as String?,
      accountNumber: freezed == accountNumber
          ? _value.accountNumber
          : accountNumber // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentInfoImpl implements _PaymentInfo {
  const _$PaymentInfoImpl(
      {required this.method,
      required this.status,
      required this.amount,
      required this.currency,
      this.transactionId,
      this.paymentGateway,
      this.paidAt,
      this.failureReason,
      this.cardLast4,
      this.cardBrand,
      this.upiId,
      this.bankName,
      this.accountNumber});

  factory _$PaymentInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentInfoImplFromJson(json);

  @override
  final PaymentMethod method;
  @override
  final PaymentStatus status;
  @override
  final double amount;
  @override
  final String currency;
  @override
  final String? transactionId;
  @override
  final String? paymentGateway;
  @override
  final DateTime? paidAt;
  @override
  final String? failureReason;
// Card details (masked)
  @override
  final String? cardLast4;
  @override
  final String? cardBrand;
// UPI details
  @override
  final String? upiId;
// Bank transfer details
  @override
  final String? bankName;
  @override
  final String? accountNumber;

  @override
  String toString() {
    return 'PaymentInfo(method: $method, status: $status, amount: $amount, currency: $currency, transactionId: $transactionId, paymentGateway: $paymentGateway, paidAt: $paidAt, failureReason: $failureReason, cardLast4: $cardLast4, cardBrand: $cardBrand, upiId: $upiId, bankName: $bankName, accountNumber: $accountNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentInfoImpl &&
            (identical(other.method, method) || other.method == method) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.paymentGateway, paymentGateway) ||
                other.paymentGateway == paymentGateway) &&
            (identical(other.paidAt, paidAt) || other.paidAt == paidAt) &&
            (identical(other.failureReason, failureReason) ||
                other.failureReason == failureReason) &&
            (identical(other.cardLast4, cardLast4) ||
                other.cardLast4 == cardLast4) &&
            (identical(other.cardBrand, cardBrand) ||
                other.cardBrand == cardBrand) &&
            (identical(other.upiId, upiId) || other.upiId == upiId) &&
            (identical(other.bankName, bankName) ||
                other.bankName == bankName) &&
            (identical(other.accountNumber, accountNumber) ||
                other.accountNumber == accountNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      method,
      status,
      amount,
      currency,
      transactionId,
      paymentGateway,
      paidAt,
      failureReason,
      cardLast4,
      cardBrand,
      upiId,
      bankName,
      accountNumber);

  /// Create a copy of PaymentInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentInfoImplCopyWith<_$PaymentInfoImpl> get copyWith =>
      __$$PaymentInfoImplCopyWithImpl<_$PaymentInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentInfoImplToJson(
      this,
    );
  }
}

abstract class _PaymentInfo implements PaymentInfo {
  const factory _PaymentInfo(
      {required final PaymentMethod method,
      required final PaymentStatus status,
      required final double amount,
      required final String currency,
      final String? transactionId,
      final String? paymentGateway,
      final DateTime? paidAt,
      final String? failureReason,
      final String? cardLast4,
      final String? cardBrand,
      final String? upiId,
      final String? bankName,
      final String? accountNumber}) = _$PaymentInfoImpl;

  factory _PaymentInfo.fromJson(Map<String, dynamic> json) =
      _$PaymentInfoImpl.fromJson;

  @override
  PaymentMethod get method;
  @override
  PaymentStatus get status;
  @override
  double get amount;
  @override
  String get currency;
  @override
  String? get transactionId;
  @override
  String? get paymentGateway;
  @override
  DateTime? get paidAt;
  @override
  String? get failureReason; // Card details (masked)
  @override
  String? get cardLast4;
  @override
  String? get cardBrand; // UPI details
  @override
  String? get upiId; // Bank transfer details
  @override
  String? get bankName;
  @override
  String? get accountNumber;

  /// Create a copy of PaymentInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentInfoImplCopyWith<_$PaymentInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderStatusUpdate _$OrderStatusUpdateFromJson(Map<String, dynamic> json) {
  return _OrderStatusUpdate.fromJson(json);
}

/// @nodoc
mixin _$OrderStatusUpdate {
  OrderStatus get status => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get updatedBy => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;

  /// Serializes this OrderStatusUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OrderStatusUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderStatusUpdateCopyWith<OrderStatusUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderStatusUpdateCopyWith<$Res> {
  factory $OrderStatusUpdateCopyWith(
          OrderStatusUpdate value, $Res Function(OrderStatusUpdate) then) =
      _$OrderStatusUpdateCopyWithImpl<$Res, OrderStatusUpdate>;
  @useResult
  $Res call(
      {OrderStatus status,
      DateTime timestamp,
      String message,
      String? location,
      String? updatedBy,
      String? notes,
      double? latitude,
      double? longitude});
}

/// @nodoc
class _$OrderStatusUpdateCopyWithImpl<$Res, $Val extends OrderStatusUpdate>
    implements $OrderStatusUpdateCopyWith<$Res> {
  _$OrderStatusUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderStatusUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? timestamp = null,
    Object? message = null,
    Object? location = freezed,
    Object? updatedBy = freezed,
    Object? notes = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OrderStatus,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderStatusUpdateImplCopyWith<$Res>
    implements $OrderStatusUpdateCopyWith<$Res> {
  factory _$$OrderStatusUpdateImplCopyWith(_$OrderStatusUpdateImpl value,
          $Res Function(_$OrderStatusUpdateImpl) then) =
      __$$OrderStatusUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {OrderStatus status,
      DateTime timestamp,
      String message,
      String? location,
      String? updatedBy,
      String? notes,
      double? latitude,
      double? longitude});
}

/// @nodoc
class __$$OrderStatusUpdateImplCopyWithImpl<$Res>
    extends _$OrderStatusUpdateCopyWithImpl<$Res, _$OrderStatusUpdateImpl>
    implements _$$OrderStatusUpdateImplCopyWith<$Res> {
  __$$OrderStatusUpdateImplCopyWithImpl(_$OrderStatusUpdateImpl _value,
      $Res Function(_$OrderStatusUpdateImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderStatusUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? timestamp = null,
    Object? message = null,
    Object? location = freezed,
    Object? updatedBy = freezed,
    Object? notes = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_$OrderStatusUpdateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OrderStatus,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedBy: freezed == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderStatusUpdateImpl implements _OrderStatusUpdate {
  const _$OrderStatusUpdateImpl(
      {required this.status,
      required this.timestamp,
      required this.message,
      this.location,
      this.updatedBy,
      this.notes,
      this.latitude,
      this.longitude});

  factory _$OrderStatusUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderStatusUpdateImplFromJson(json);

  @override
  final OrderStatus status;
  @override
  final DateTime timestamp;
  @override
  final String message;
  @override
  final String? location;
  @override
  final String? updatedBy;
  @override
  final String? notes;
  @override
  final double? latitude;
  @override
  final double? longitude;

  @override
  String toString() {
    return 'OrderStatusUpdate(status: $status, timestamp: $timestamp, message: $message, location: $location, updatedBy: $updatedBy, notes: $notes, latitude: $latitude, longitude: $longitude)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderStatusUpdateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, timestamp, message,
      location, updatedBy, notes, latitude, longitude);

  /// Create a copy of OrderStatusUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderStatusUpdateImplCopyWith<_$OrderStatusUpdateImpl> get copyWith =>
      __$$OrderStatusUpdateImplCopyWithImpl<_$OrderStatusUpdateImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderStatusUpdateImplToJson(
      this,
    );
  }
}

abstract class _OrderStatusUpdate implements OrderStatusUpdate {
  const factory _OrderStatusUpdate(
      {required final OrderStatus status,
      required final DateTime timestamp,
      required final String message,
      final String? location,
      final String? updatedBy,
      final String? notes,
      final double? latitude,
      final double? longitude}) = _$OrderStatusUpdateImpl;

  factory _OrderStatusUpdate.fromJson(Map<String, dynamic> json) =
      _$OrderStatusUpdateImpl.fromJson;

  @override
  OrderStatus get status;
  @override
  DateTime get timestamp;
  @override
  String get message;
  @override
  String? get location;
  @override
  String? get updatedBy;
  @override
  String? get notes;
  @override
  double? get latitude;
  @override
  double? get longitude;

  /// Create a copy of OrderStatusUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderStatusUpdateImplCopyWith<_$OrderStatusUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeliveryLocation _$DeliveryLocationFromJson(Map<String, dynamic> json) {
  return _DeliveryLocation.fromJson(json);
}

/// @nodoc
mixin _$DeliveryLocation {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  double? get accuracy => throw _privateConstructorUsedError;
  double? get speed => throw _privateConstructorUsedError;
  double? get heading => throw _privateConstructorUsedError;

  /// Serializes this DeliveryLocation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeliveryLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeliveryLocationCopyWith<DeliveryLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryLocationCopyWith<$Res> {
  factory $DeliveryLocationCopyWith(
          DeliveryLocation value, $Res Function(DeliveryLocation) then) =
      _$DeliveryLocationCopyWithImpl<$Res, DeliveryLocation>;
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      DateTime timestamp,
      String? address,
      double? accuracy,
      double? speed,
      double? heading});
}

/// @nodoc
class _$DeliveryLocationCopyWithImpl<$Res, $Val extends DeliveryLocation>
    implements $DeliveryLocationCopyWith<$Res> {
  _$DeliveryLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeliveryLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? timestamp = null,
    Object? address = freezed,
    Object? accuracy = freezed,
    Object? speed = freezed,
    Object? heading = freezed,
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
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      accuracy: freezed == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double?,
      speed: freezed == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double?,
      heading: freezed == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeliveryLocationImplCopyWith<$Res>
    implements $DeliveryLocationCopyWith<$Res> {
  factory _$$DeliveryLocationImplCopyWith(_$DeliveryLocationImpl value,
          $Res Function(_$DeliveryLocationImpl) then) =
      __$$DeliveryLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      DateTime timestamp,
      String? address,
      double? accuracy,
      double? speed,
      double? heading});
}

/// @nodoc
class __$$DeliveryLocationImplCopyWithImpl<$Res>
    extends _$DeliveryLocationCopyWithImpl<$Res, _$DeliveryLocationImpl>
    implements _$$DeliveryLocationImplCopyWith<$Res> {
  __$$DeliveryLocationImplCopyWithImpl(_$DeliveryLocationImpl _value,
      $Res Function(_$DeliveryLocationImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeliveryLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? timestamp = null,
    Object? address = freezed,
    Object? accuracy = freezed,
    Object? speed = freezed,
    Object? heading = freezed,
  }) {
    return _then(_$DeliveryLocationImpl(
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
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      accuracy: freezed == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double?,
      speed: freezed == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double?,
      heading: freezed == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryLocationImpl implements _DeliveryLocation {
  const _$DeliveryLocationImpl(
      {required this.latitude,
      required this.longitude,
      required this.timestamp,
      this.address,
      this.accuracy,
      this.speed,
      this.heading});

  factory _$DeliveryLocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryLocationImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final DateTime timestamp;
  @override
  final String? address;
  @override
  final double? accuracy;
  @override
  final double? speed;
  @override
  final double? heading;

  @override
  String toString() {
    return 'DeliveryLocation(latitude: $latitude, longitude: $longitude, timestamp: $timestamp, address: $address, accuracy: $accuracy, speed: $speed, heading: $heading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryLocationImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy) &&
            (identical(other.speed, speed) || other.speed == speed) &&
            (identical(other.heading, heading) || other.heading == heading));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, timestamp,
      address, accuracy, speed, heading);

  /// Create a copy of DeliveryLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryLocationImplCopyWith<_$DeliveryLocationImpl> get copyWith =>
      __$$DeliveryLocationImplCopyWithImpl<_$DeliveryLocationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryLocationImplToJson(
      this,
    );
  }
}

abstract class _DeliveryLocation implements DeliveryLocation {
  const factory _DeliveryLocation(
      {required final double latitude,
      required final double longitude,
      required final DateTime timestamp,
      final String? address,
      final double? accuracy,
      final double? speed,
      final double? heading}) = _$DeliveryLocationImpl;

  factory _DeliveryLocation.fromJson(Map<String, dynamic> json) =
      _$DeliveryLocationImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  DateTime get timestamp;
  @override
  String? get address;
  @override
  double? get accuracy;
  @override
  double? get speed;
  @override
  double? get heading;

  /// Create a copy of DeliveryLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryLocationImplCopyWith<_$DeliveryLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
