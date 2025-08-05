// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeliveryImpl _$$DeliveryImplFromJson(Map<String, dynamic> json) =>
    _$DeliveryImpl(
      id: json['id'] as String,
      orderId: json['orderId'] as String,
      driverId: json['driverId'] as String,
      customerId: json['customerId'] as String,
      status: $enumDecode(_$DeliveryStatusEnumMap, json['status']),
      pickupAddress: DeliveryAddress.fromJson(
          json['pickupAddress'] as Map<String, dynamic>),
      deliveryAddress: DeliveryAddress.fromJson(
          json['deliveryAddress'] as Map<String, dynamic>),
      assignedAt: DateTime.parse(json['assignedAt'] as String),
      estimatedPickupTime: json['estimatedPickupTime'] == null
          ? null
          : DateTime.parse(json['estimatedPickupTime'] as String),
      actualPickupTime: json['actualPickupTime'] == null
          ? null
          : DateTime.parse(json['actualPickupTime'] as String),
      estimatedDeliveryTime: json['estimatedDeliveryTime'] == null
          ? null
          : DateTime.parse(json['estimatedDeliveryTime'] as String),
      actualDeliveryTime: json['actualDeliveryTime'] == null
          ? null
          : DateTime.parse(json['actualDeliveryTime'] as String),
      route: (json['route'] as List<dynamic>?)
          ?.map((e) => RoutePoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalDistance: (json['totalDistance'] as num?)?.toDouble(),
      estimatedDuration: (json['estimatedDuration'] as num?)?.toInt(),
      navigationInstructions: json['navigationInstructions'] as String?,
      currentLocation: json['currentLocation'] == null
          ? null
          : LocationPoint.fromJson(
              json['currentLocation'] as Map<String, dynamic>),
      lastLocationUpdate: json['lastLocationUpdate'] == null
          ? null
          : DateTime.parse(json['lastLocationUpdate'] as String),
      items: (json['items'] as List<dynamic>)
          .map((e) => DeliveryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalWeight: (json['totalWeight'] as num?)?.toDouble(),
      specialInstructions: json['specialInstructions'] as String?,
      deliveryNotes: json['deliveryNotes'] as String?,
      paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['paymentMethod']),
      cashToCollect: (json['cashToCollect'] as num?)?.toDouble(),
      paymentCollected: json['paymentCollected'] as bool?,
      pickupPhotos: (json['pickupPhotos'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      deliveryPhotos: (json['deliveryPhotos'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      customerSignature: json['customerSignature'] as String?,
      deliveryProofNote: json['deliveryProofNote'] as String?,
      messages: (json['messages'] as List<dynamic>?)
          ?.map((e) => DeliveryMessage.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastCustomerContact: json['lastCustomerContact'] == null
          ? null
          : DateTime.parse(json['lastCustomerContact'] as String),
      customerRating: (json['customerRating'] as num?)?.toDouble(),
      customerFeedback: json['customerFeedback'] as String?,
      driverSelfRating: (json['driverSelfRating'] as num?)?.toDouble(),
      driverNotes: json['driverNotes'] as String?,
      issues: (json['issues'] as List<dynamic>?)
          ?.map((e) => DeliveryIssue.fromJson(e as Map<String, dynamic>))
          .toList(),
      needsSupport: json['needsSupport'] as bool?,
      supportNotes: json['supportNotes'] as String?,
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble(),
      driverEarnings: (json['driverEarnings'] as num?)?.toDouble(),
      tips: (json['tips'] as num?)?.toDouble(),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$DeliveryImplToJson(_$DeliveryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderId': instance.orderId,
      'driverId': instance.driverId,
      'customerId': instance.customerId,
      'status': _$DeliveryStatusEnumMap[instance.status]!,
      'pickupAddress': instance.pickupAddress,
      'deliveryAddress': instance.deliveryAddress,
      'assignedAt': instance.assignedAt.toIso8601String(),
      'estimatedPickupTime': instance.estimatedPickupTime?.toIso8601String(),
      'actualPickupTime': instance.actualPickupTime?.toIso8601String(),
      'estimatedDeliveryTime':
          instance.estimatedDeliveryTime?.toIso8601String(),
      'actualDeliveryTime': instance.actualDeliveryTime?.toIso8601String(),
      'route': instance.route,
      'totalDistance': instance.totalDistance,
      'estimatedDuration': instance.estimatedDuration,
      'navigationInstructions': instance.navigationInstructions,
      'currentLocation': instance.currentLocation,
      'lastLocationUpdate': instance.lastLocationUpdate?.toIso8601String(),
      'items': instance.items,
      'totalWeight': instance.totalWeight,
      'specialInstructions': instance.specialInstructions,
      'deliveryNotes': instance.deliveryNotes,
      'paymentMethod': _$PaymentMethodEnumMap[instance.paymentMethod]!,
      'cashToCollect': instance.cashToCollect,
      'paymentCollected': instance.paymentCollected,
      'pickupPhotos': instance.pickupPhotos,
      'deliveryPhotos': instance.deliveryPhotos,
      'customerSignature': instance.customerSignature,
      'deliveryProofNote': instance.deliveryProofNote,
      'messages': instance.messages,
      'lastCustomerContact': instance.lastCustomerContact?.toIso8601String(),
      'customerRating': instance.customerRating,
      'customerFeedback': instance.customerFeedback,
      'driverSelfRating': instance.driverSelfRating,
      'driverNotes': instance.driverNotes,
      'issues': instance.issues,
      'needsSupport': instance.needsSupport,
      'supportNotes': instance.supportNotes,
      'deliveryFee': instance.deliveryFee,
      'driverEarnings': instance.driverEarnings,
      'tips': instance.tips,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'metadata': instance.metadata,
    };

const _$DeliveryStatusEnumMap = {
  DeliveryStatus.assigned: 'assigned',
  DeliveryStatus.accepted: 'accepted',
  DeliveryStatus.enRouteToPickup: 'en_route_to_pickup',
  DeliveryStatus.arrivedAtPickup: 'arrived_at_pickup',
  DeliveryStatus.pickedUp: 'picked_up',
  DeliveryStatus.enRouteToDelivery: 'en_route_to_delivery',
  DeliveryStatus.arrivedAtDelivery: 'arrived_at_delivery',
  DeliveryStatus.delivered: 'delivered',
  DeliveryStatus.failed: 'failed',
  DeliveryStatus.cancelled: 'cancelled',
  DeliveryStatus.returned: 'returned',
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.cashOnDelivery: 'cash_on_delivery',
  PaymentMethod.prepaid: 'prepaid',
  PaymentMethod.cardOnDelivery: 'card_on_delivery',
};

_$DeliveryItemImpl _$$DeliveryItemImplFromJson(Map<String, dynamic> json) =>
    _$DeliveryItemImpl(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String,
      productImage: json['productImage'] as String?,
      description: json['description'] as String?,
      specialHandling: json['specialHandling'] as String?,
      isTemperatureSensitive: json['isTemperatureSensitive'] as bool?,
      isFragile: json['isFragile'] as bool?,
      requiresRefrigeration: json['requiresRefrigeration'] as bool?,
      status: $enumDecodeNullable(_$DeliveryItemStatusEnumMap, json['status']),
      statusNote: json['statusNote'] as String?,
    );

Map<String, dynamic> _$$DeliveryItemImplToJson(_$DeliveryItemImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'productImage': instance.productImage,
      'description': instance.description,
      'specialHandling': instance.specialHandling,
      'isTemperatureSensitive': instance.isTemperatureSensitive,
      'isFragile': instance.isFragile,
      'requiresRefrigeration': instance.requiresRefrigeration,
      'status': _$DeliveryItemStatusEnumMap[instance.status],
      'statusNote': instance.statusNote,
    };

const _$DeliveryItemStatusEnumMap = {
  DeliveryItemStatus.pending: 'pending',
  DeliveryItemStatus.pickedUp: 'picked_up',
  DeliveryItemStatus.inTransit: 'in_transit',
  DeliveryItemStatus.delivered: 'delivered',
  DeliveryItemStatus.damaged: 'damaged',
  DeliveryItemStatus.missing: 'missing',
  DeliveryItemStatus.refused: 'refused',
};

_$LocationPointImpl _$$LocationPointImplFromJson(Map<String, dynamic> json) =>
    _$LocationPointImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      accuracy: (json['accuracy'] as num?)?.toDouble(),
      altitude: (json['altitude'] as num?)?.toDouble(),
      speed: (json['speed'] as num?)?.toDouble(),
      heading: (json['heading'] as num?)?.toDouble(),
      address: json['address'] as String?,
    );

Map<String, dynamic> _$$LocationPointImplToJson(_$LocationPointImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'timestamp': instance.timestamp.toIso8601String(),
      'accuracy': instance.accuracy,
      'altitude': instance.altitude,
      'speed': instance.speed,
      'heading': instance.heading,
      'address': instance.address,
    };

_$RoutePointImpl _$$RoutePointImplFromJson(Map<String, dynamic> json) =>
    _$RoutePointImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      sequence: (json['sequence'] as num).toInt(),
      instruction: json['instruction'] as String?,
      distanceToNext: (json['distanceToNext'] as num?)?.toDouble(),
      timeToNext: (json['timeToNext'] as num?)?.toInt(),
      streetName: json['streetName'] as String?,
      landmark: json['landmark'] as String?,
    );

Map<String, dynamic> _$$RoutePointImplToJson(_$RoutePointImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'sequence': instance.sequence,
      'instruction': instance.instruction,
      'distanceToNext': instance.distanceToNext,
      'timeToNext': instance.timeToNext,
      'streetName': instance.streetName,
      'landmark': instance.landmark,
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
      contactPerson: json['contactPerson'] as String?,
      contactPhone: json['contactPhone'] as String?,
      accessInstructions: json['accessInstructions'] as String?,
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
      'contactPerson': instance.contactPerson,
      'contactPhone': instance.contactPhone,
      'accessInstructions': instance.accessInstructions,
    };

_$DeliveryMessageImpl _$$DeliveryMessageImplFromJson(
        Map<String, dynamic> json) =>
    _$DeliveryMessageImpl(
      id: json['id'] as String,
      senderId: json['senderId'] as String,
      senderType: json['senderType'] as String,
      message: json['message'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      messageType: json['messageType'] as String?,
      imageUrl: json['imageUrl'] as String?,
      location: json['location'] == null
          ? null
          : LocationPoint.fromJson(json['location'] as Map<String, dynamic>),
      isRead: json['isRead'] as bool?,
    );

Map<String, dynamic> _$$DeliveryMessageImplToJson(
        _$DeliveryMessageImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'senderId': instance.senderId,
      'senderType': instance.senderType,
      'message': instance.message,
      'timestamp': instance.timestamp.toIso8601String(),
      'messageType': instance.messageType,
      'imageUrl': instance.imageUrl,
      'location': instance.location,
      'isRead': instance.isRead,
    };

_$DeliveryIssueImpl _$$DeliveryIssueImplFromJson(Map<String, dynamic> json) =>
    _$DeliveryIssueImpl(
      id: json['id'] as String,
      type: $enumDecode(_$DeliveryIssueTypeEnumMap, json['type']),
      description: json['description'] as String,
      reportedAt: DateTime.parse(json['reportedAt'] as String),
      status: $enumDecode(_$IssueStatusEnumMap, json['status']),
      reportedBy: json['reportedBy'] as String?,
      resolution: json['resolution'] as String?,
      resolvedAt: json['resolvedAt'] == null
          ? null
          : DateTime.parse(json['resolvedAt'] as String),
      resolvedBy: json['resolvedBy'] as String?,
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$DeliveryIssueImplToJson(_$DeliveryIssueImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$DeliveryIssueTypeEnumMap[instance.type]!,
      'description': instance.description,
      'reportedAt': instance.reportedAt.toIso8601String(),
      'status': _$IssueStatusEnumMap[instance.status]!,
      'reportedBy': instance.reportedBy,
      'resolution': instance.resolution,
      'resolvedAt': instance.resolvedAt?.toIso8601String(),
      'resolvedBy': instance.resolvedBy,
      'attachments': instance.attachments,
    };

const _$DeliveryIssueTypeEnumMap = {
  DeliveryIssueType.customerNotAvailable: 'customer_not_available',
  DeliveryIssueType.wrongAddress: 'wrong_address',
  DeliveryIssueType.productDamaged: 'product_damaged',
  DeliveryIssueType.productMissing: 'product_missing',
  DeliveryIssueType.paymentIssue: 'payment_issue',
  DeliveryIssueType.vehicleBreakdown: 'vehicle_breakdown',
  DeliveryIssueType.trafficDelay: 'traffic_delay',
  DeliveryIssueType.weatherIssue: 'weather_issue',
  DeliveryIssueType.customerComplaint: 'customer_complaint',
  DeliveryIssueType.other: 'other',
};

const _$IssueStatusEnumMap = {
  IssueStatus.open: 'open',
  IssueStatus.inProgress: 'in_progress',
  IssueStatus.resolved: 'resolved',
  IssueStatus.closed: 'closed',
};
