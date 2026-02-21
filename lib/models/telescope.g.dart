// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'telescope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Telescope _$TelescopeFromJson(Map<String, dynamic> json) => _Telescope(
  id: json['id'] as String?,
  model: json['model'] as String,
  brand: BrandModel.fromJson(json['brand'] as Map<String, dynamic>),
  type: json['type'] as String,
  dimension: json['dimension'] as String,
  weightInPounds: json['weightInPounds'] as num,
  lestDiameterInMM: json['lestDiameterInMM'] as num,
  mountDescription: json['mountDescription'] as String,
  focusType: json['focusType'] as String,
  price: json['price'] as num,
  stock: json['stock'] as num,
  avgRating: json['avgRating'] as num? ?? 0.0,
  discount: json['discount'] as num? ?? 0,
  thumbnail: ImageModel.fromJson(json['thumbnail'] as Map<String, dynamic>),
  images: (json['images'] as List<dynamic>)
      .map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  description: json['description'] as String?,
);

Map<String, dynamic> _$TelescopeToJson(_Telescope instance) =>
    <String, dynamic>{
      'id': instance.id,
      'model': instance.model,
      'brand': instance.brand.toJson(),
      'type': instance.type,
      'dimension': instance.dimension,
      'weightInPounds': instance.weightInPounds,
      'lestDiameterInMM': instance.lestDiameterInMM,
      'mountDescription': instance.mountDescription,
      'focusType': instance.focusType,
      'price': instance.price,
      'stock': instance.stock,
      'avgRating': instance.avgRating,
      'discount': instance.discount,
      'thumbnail': instance.thumbnail.toJson(),
      'images': instance.images.map((e) => e.toJson()).toList(),
      'description': instance.description,
    };
