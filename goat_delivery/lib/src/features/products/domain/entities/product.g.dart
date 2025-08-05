// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductImpl _$$ProductImplFromJson(Map<String, dynamic> json) =>
    _$ProductImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      category: $enumDecode(_$ProductCategoryEnumMap, json['category']),
      type: $enumDecode(_$ProductTypeEnumMap, json['type']),
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String,
      stockQuantity: (json['stockQuantity'] as num).toInt(),
      unit: json['unit'] as String,
      sellerId: json['sellerId'] as String,
      sellerName: json['sellerName'] as String,
      status: $enumDecode(_$ProductStatusEnumMap, json['status']),
      imageUrls:
          (json['imageUrls'] as List<dynamic>).map((e) => e as String).toList(),
      thumbnailUrl: json['thumbnailUrl'] as String?,
      weight: (json['weight'] as num?)?.toDouble(),
      breed: json['breed'] as String?,
      origin: json['origin'] as String?,
      ageGroup: json['ageGroup'] as String?,
      feedType: json['feedType'] as String?,
      certifications: json['certifications'] as String?,
      cutType: json['cutType'] as String?,
      meatGrade: json['meatGrade'] as String?,
      processingDate: json['processingDate'] as String?,
      expiryDate: json['expiryDate'] as String?,
      isHalal: json['isHalal'] as bool?,
      isOrganic: json['isOrganic'] as bool?,
      isFreshSlaughtered: json['isFreshSlaughtered'] as bool?,
      gender: json['gender'] as String?,
      ageInMonths: (json['ageInMonths'] as num?)?.toInt(),
      liveWeight: (json['liveWeight'] as num?)?.toDouble(),
      healthStatus: json['healthStatus'] as String?,
      vaccinationRecord: json['vaccinationRecord'] as String?,
      originalPrice: (json['originalPrice'] as num?)?.toDouble(),
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble(),
      isOnSale: json['isOnSale'] as bool?,
      saleEndDate: json['saleEndDate'] == null
          ? null
          : DateTime.parse(json['saleEndDate'] as String),
      averageRating: (json['averageRating'] as num?)?.toDouble(),
      totalReviews: (json['totalReviews'] as num?)?.toInt(),
      totalSales: (json['totalSales'] as num?)?.toInt(),
      isAvailable: json['isAvailable'] as bool?,
      availabilityNote: json['availabilityNote'] as String?,
      availableDays: (json['availableDays'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      deliveryTime: json['deliveryTime'] as String?,
      minimumOrderQuantity: (json['minimumOrderQuantity'] as num?)?.toDouble(),
      maximumOrderQuantity: (json['maximumOrderQuantity'] as num?)?.toDouble(),
      farmLocation: json['farmLocation'] as String?,
      processingLocation: json['processingLocation'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$ProductImplToJson(_$ProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'category': _$ProductCategoryEnumMap[instance.category]!,
      'type': _$ProductTypeEnumMap[instance.type]!,
      'price': instance.price,
      'currency': instance.currency,
      'stockQuantity': instance.stockQuantity,
      'unit': instance.unit,
      'sellerId': instance.sellerId,
      'sellerName': instance.sellerName,
      'status': _$ProductStatusEnumMap[instance.status]!,
      'imageUrls': instance.imageUrls,
      'thumbnailUrl': instance.thumbnailUrl,
      'weight': instance.weight,
      'breed': instance.breed,
      'origin': instance.origin,
      'ageGroup': instance.ageGroup,
      'feedType': instance.feedType,
      'certifications': instance.certifications,
      'cutType': instance.cutType,
      'meatGrade': instance.meatGrade,
      'processingDate': instance.processingDate,
      'expiryDate': instance.expiryDate,
      'isHalal': instance.isHalal,
      'isOrganic': instance.isOrganic,
      'isFreshSlaughtered': instance.isFreshSlaughtered,
      'gender': instance.gender,
      'ageInMonths': instance.ageInMonths,
      'liveWeight': instance.liveWeight,
      'healthStatus': instance.healthStatus,
      'vaccinationRecord': instance.vaccinationRecord,
      'originalPrice': instance.originalPrice,
      'discountPercentage': instance.discountPercentage,
      'isOnSale': instance.isOnSale,
      'saleEndDate': instance.saleEndDate?.toIso8601String(),
      'averageRating': instance.averageRating,
      'totalReviews': instance.totalReviews,
      'totalSales': instance.totalSales,
      'isAvailable': instance.isAvailable,
      'availabilityNote': instance.availabilityNote,
      'availableDays': instance.availableDays,
      'deliveryTime': instance.deliveryTime,
      'minimumOrderQuantity': instance.minimumOrderQuantity,
      'maximumOrderQuantity': instance.maximumOrderQuantity,
      'farmLocation': instance.farmLocation,
      'processingLocation': instance.processingLocation,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'tags': instance.tags,
      'metadata': instance.metadata,
    };

const _$ProductCategoryEnumMap = {
  ProductCategory.goat: 'goat',
  ProductCategory.beef: 'beef',
  ProductCategory.mutton: 'mutton',
  ProductCategory.chicken: 'chicken',
  ProductCategory.seafood: 'seafood',
  ProductCategory.pork: 'pork',
  ProductCategory.other: 'other',
};

const _$ProductTypeEnumMap = {
  ProductType.liveAnimal: 'live_animal',
  ProductType.freshMeat: 'fresh_meat',
  ProductType.processedMeat: 'processed_meat',
  ProductType.frozenMeat: 'frozen_meat',
  ProductType.driedMeat: 'dried_meat',
};

const _$ProductStatusEnumMap = {
  ProductStatus.active: 'active',
  ProductStatus.inactive: 'inactive',
  ProductStatus.outOfStock: 'out_of_stock',
  ProductStatus.discontinued: 'discontinued',
  ProductStatus.pendingApproval: 'pending_approval',
  ProductStatus.rejected: 'rejected',
};
