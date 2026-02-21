import 'package:freezed_annotation/freezed_annotation.dart';

import 'brand_model.dart';
import 'image_model.dart';

part 'telescope.freezed.dart';

part 'telescope.g.dart';

@unfreezed
class Telescope with _$Telescope {
  @JsonSerializable(explicitToJson: true)
  factory Telescope({
    String? id,
    required String model,
    required BrandModel brand,
    // @JsonKey(fromJson: _brandFromJson, toJson: _brandToJson),
    required String type,
    required String dimension,
    required num weightInPounds,
    required num lestDiameterInMM,
    required String mountDescription,
    required String focusType,
    required num price,
    required num stock,
    // required num avgRating,
    @Default(0.0) num avgRating,
    // required num discount,
    @Default(0) num discount,
    required ImageModel thumbnail,
    required List<ImageModel> images,
    String? description,
  }) = _Telescope;

  factory Telescope.fromJson(Map<String, dynamic> json) =>
      _$TelescopeFromJson(json);

  @override
  late num avgRating;

  @override
  late BrandModel brand;

  @override
  late String? description;

  @override
  late String dimension;

  @override
  late num discount;

  @override
  late String? id;

  @override
  late List<ImageModel> images;

  @override
  late num lestDiameterInMM;

  @override
  late String model;

  @override
  late String mountDescription;

  @override
  late num price;

  @override
  late num stock;

  @override
  late ImageModel thumbnail;

  @override
  late String type;

  @override
  late num weightInPounds;

  @override
  late String focusType;

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'model': model,
      'brand': brand.toJson(), // Convert BrandModel to JSON
      'type': type,
      'dimension': dimension,
      'weightInPounds': weightInPounds,
      'lestDiameterInMM': lestDiameterInMM,
      'mountDescription': mountDescription,
      'focusType': focusType,
      'price': price,
      'stock': stock,
      'avgRating': avgRating,
      'discount': discount,
      'thumbnail': thumbnail.toJson(), // Convert ImageModel to JSON
      'images': images.map((img) => img.toJson()).toList(), // Convert list of ImageModel to JSON
      'description': description,
    };
  }
}
