// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderImpl _$$OrderImplFromJson(Map<String, dynamic> json) => _$OrderImpl(
      id: json['id'] as String,
      customerId: json['customerId'] as String,
      customerName: json['customerName'] as String,
      customerPhone: json['customerPhone'] as String,
      status: $enumDecode(_$OrderStatusEnumMap, json['status']),
      items: (json['items'] as List<dynamic>)
          .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      deliveryAddress: DeliveryAddress.fromJson(
          json['deliveryAddress'] as Map<String, dynamic>),
      paymentInfo:
          PaymentInfo.fromJson(json['paymentInfo'] as Map<String, dynamic>),
      subtotal: (json['subtotal'] as num).toDouble(),
      deliveryFee: (json['deliveryFee'] as num).toDouble(),
      tax: (json['tax'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      currency: json['currency'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      driverId: json['driverId'] as String?,
      driverName: json['driverName'] as String?,
      driverPhone: json['driverPhone'] as String?,
      driverAssignedAt: json['driverAssignedAt'] == null
          ? null
          : DateTime.parse(json['driverAssignedAt'] as String),
      estimatedDeliveryTime: json['estimatedDeliveryTime'] == null
          ? null
          : DateTime.parse(json['estimatedDeliveryTime'] as String),
      actualDeliveryTime: json['actualDeliveryTime'] == null
          ? null
          : DateTime.parse(json['actualDeliveryTime'] as String),
      statusUpdates: (json['statusUpdates'] as List<dynamic>?)
          ?.map((e) => OrderStatusUpdate.fromJson(e as Map<String, dynamic>))
          .toList(),
      currentLocation: json['currentLocation'] == null
          ? null
          : DeliveryLocation.fromJson(
              json['currentLocation'] as Map<String, dynamic>),
      specialInstructions: json['specialInstructions'] as String?,
      deliveryNotes: json['deliveryNotes'] as String?,
      customerRating: (json['customerRating'] as num?)?.toDouble(),
      customerFeedback: json['customerFeedback'] as String?,
      driverRating: (json['driverRating'] as num?)?.toDouble(),
      driverFeedback: json['driverFeedback'] as String?,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      orderSource: json['orderSource'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$OrderImplToJson(_$OrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'customerPhone': instance.customerPhone,
      'status': _$OrderStatusEnumMap[instance.status]!,
      'items': instance.items,
      'deliveryAddress': instance.deliveryAddress,
      'paymentInfo': instance.paymentInfo,
      'subtotal': instance.subtotal,
      'deliveryFee': instance.deliveryFee,
      'tax': instance.tax,
      'total': instance.total,
      'currency': instance.currency,
      'createdAt': instance.createdAt.toIso8601String(),
      'driverId': instance.driverId,
      'driverName': instance.driverName,
      'driverPhone': instance.driverPhone,
      'driverAssignedAt': instance.driverAssignedAt?.toIso8601String(),
      'estimatedDeliveryTime':
          instance.estimatedDeliveryTime?.toIso8601String(),
      'actualDeliveryTime': instance.actualDeliveryTime?.toIso8601String(),
      'statusUpdates': instance.statusUpdates,
      'currentLocation': instance.currentLocation,
      'specialInstructions': instance.specialInstructions,
      'deliveryNotes': instance.deliveryNotes,
      'customerRating': instance.customerRating,
      'customerFeedback': instance.customerFeedback,
      'driverRating': instance.driverRating,
      'driverFeedback': instance.driverFeedback,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'orderSource': instance.orderSource,
      'metadata': instance.metadata,
    };

const _$OrderStatusEnumMap = {
  OrderStatus.pending: 'pending',
  OrderStatus.confirmed: 'confirmed',
  OrderStatus.preparing: 'preparing',
  OrderStatus.readyForPickup: 'ready_for_pickup',
  OrderStatus.pickedUp: 'picked_up',
  OrderStatus.inTransit: 'in_transit',
  OrderStatus.delivered: 'delivered',
  OrderStatus.cancelled: 'cancelled',
  OrderStatus.refunded: 'refunded',
};

_$OrderItemImpl _$$OrderItemImplFromJson(Map<String, dynamic> json) =>
    _$OrderItemImpl(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      productImage: json['productImage'] as String,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String,
      totalPrice: (json['totalPrice'] as num).toDouble(),
      productDescription: json['productDescription'] as String?,
      sellerId: json['sellerId'] as String?,
      sellerName: json['sellerName'] as String?,
      breed: json['breed'] as String?,
      cutType: json['cutType'] as String?,
      specialRequests: json['specialRequests'] as String?,
      processingInstructions: json['processingInstructions'] as String?,
      status: $enumDecodeNullable(_$OrderItemStatusEnumMap, json['status']),
      statusNote: json['statusNote'] as String?,
    );

Map<String, dynamic> _$$OrderItemImplToJson(_$OrderItemImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'productImage': instance.productImage,
      'unitPrice': instance.unitPrice,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'totalPrice': instance.totalPrice,
      'productDescription': instance.productDescription,
      'sellerId': instance.sellerId,
      'sellerName': instance.sellerName,
      'breed': instance.breed,
      'cutType': instance.cutType,
      'specialRequests': instance.specialRequests,
      'processingInstructions': instance.processingInstructions,
      'status': _$OrderItemStatusEnumMap[instance.status],
      'statusNote': instance.statusNote,
    };

const _$OrderItemStatusEnumMap = {
  OrderItemStatus.pending: 'pending',
  OrderItemStatus.confirmed: 'confirmed',
  OrderItemStatus.preparing: 'preparing',
  OrderItemStatus.ready: 'ready',
  OrderItemStatus.unavailable: 'unavailable',
  OrderItemStatus.substituted: 'substituted',
};

_$DeliveryAddressImpl _$$DeliveryAddressImplFromJson(
        Map<String, dynamic> json) =>
    _$DeliveryAddressImpl(
      fullAddress: json['fullAddress'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      zipCode: json['zipCode'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      landmark: json['landmark'] as String?,
      buildingName: json['buildingName'] as String?,
      floorNumber: json['floorNumber'] as String?,
      apartmentNumber: json['apartmentNumber'] as String?,
      contactPerson: json['contactPerson'] as String?,
      contactPhone: json['contactPhone'] as String?,
      deliveryInstructions: json['deliveryInstructions'] as String?,
    );

Map<String, dynamic> _$$DeliveryAddressImplToJson(
        _$DeliveryAddressImpl instance) =>
    <String, dynamic>{
      'fullAddress': instance.fullAddress,
      'city': instance.city,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'landmark': instance.landmark,
      'buildingName': instance.buildingName,
      'floorNumber': instance.floorNumber,
      'apartmentNumber': instance.apartmentNumber,
      'contactPerson': instance.contactPerson,
      'contactPhone': instance.contactPhone,
      'deliveryInstructions': instance.deliveryInstructions,
    };

_$PaymentInfoImpl _$$PaymentInfoImplFromJson(Map<String, dynamic> json) =>
    _$PaymentInfoImpl(
      method: $enumDecode(_$PaymentMethodEnumMap, json['method']),
      status: $enumDecode(_$PaymentStatusEnumMap, json['status']),
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      transactionId: json['transactionId'] as String?,
      paymentGateway: json['paymentGateway'] as String?,
      paidAt: json['paidAt'] == null
          ? null
          : DateTime.parse(json['paidAt'] as String),
      failureReason: json['failureReason'] as String?,
      cardLast4: json['cardLast4'] as String?,
      cardBrand: json['cardBrand'] as String?,
      upiId: json['upiId'] as String?,
      bankName: json['bankName'] as String?,
      accountNumber: json['accountNumber'] as String?,
    );

Map<String, dynamic> _$$PaymentInfoImplToJson(_$PaymentInfoImpl instance) =>
    <String, dynamic>{
      'method': _$PaymentMethodEnumMap[instance.method]!,
      'status': _$PaymentStatusEnumMap[instance.status]!,
      'amount': instance.amount,
      'currency': instance.currency,
      'transactionId': instance.transactionId,
      'paymentGateway': instance.paymentGateway,
      'paidAt': instance.paidAt?.toIso8601String(),
      'failureReason': instance.failureReason,
      'cardLast4': instance.cardLast4,
      'cardBrand': instance.cardBrand,
      'upiId': instance.upiId,
      'bankName': instance.bankName,
      'accountNumber': instance.accountNumber,
    };

const _$PaymentMethodEnumMap = {
  PaymentMethod.cashOnDelivery: 'cash_on_delivery',
  PaymentMethod.creditCard: 'credit_card',
  PaymentMethod.debitCard: 'debit_card',
  PaymentMethod.upi: 'upi',
  PaymentMethod.netBanking: 'net_banking',
  PaymentMethod.wallet: 'wallet',
  PaymentMethod.bankTransfer: 'bank_transfer',
};

const _$PaymentStatusEnumMap = {
  PaymentStatus.pending: 'pending',
  PaymentStatus.processing: 'processing',
  PaymentStatus.completed: 'completed',
  PaymentStatus.failed: 'failed',
  PaymentStatus.refunded: 'refunded',
  PaymentStatus.partiallyRefunded: 'partially_refunded',
};

_$OrderStatusUpdateImpl _$$OrderStatusUpdateImplFromJson(
        Map<String, dynamic> json) =>
    _$OrderStatusUpdateImpl(
      status: $enumDecode(_$OrderStatusEnumMap, json['status']),
      timestamp: DateTime.parse(json['timestamp'] as String),
      message: json['message'] as String,
      location: json['location'] as String?,
      updatedBy: json['updatedBy'] as String?,
      notes: json['notes'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$OrderStatusUpdateImplToJson(
        _$OrderStatusUpdateImpl instance) =>
    <String, dynamic>{
      'status': _$OrderStatusEnumMap[instance.status]!,
      'timestamp': instance.timestamp.toIso8601String(),
      'message': instance.message,
      'location': instance.location,
      'updatedBy': instance.updatedBy,
      'notes': instance.notes,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_$DeliveryLocationImpl _$$DeliveryLocationImplFromJson(
        Map<String, dynamic> json) =>
    _$DeliveryLocationImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      address: json['address'] as String?,
      accuracy: (json['accuracy'] as num?)?.toDouble(),
      speed: (json['speed'] as num?)?.toDouble(),
      heading: (json['heading'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$DeliveryLocationImplToJson(
        _$DeliveryLocationImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'timestamp': instance.timestamp.toIso8601String(),
      'address': instance.address,
      'accuracy': instance.accuracy,
      'speed': instance.speed,
      'heading': instance.heading,
    };
