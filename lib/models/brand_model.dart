const String fieldBrandId = 'id';
const String fieldBrandName = 'name';
const String collectionBrand = 'brands';



class BrandModel {
  String? id;
  String name;

  BrandModel({
    this.id,
    required this.name,
  });


  Map<String, dynamic> toMap() {
    return <String, dynamic> {
      fieldBrandId: id,
      fieldBrandName: name,
    };
  }

  factory BrandModel.fromMap(Map<String, dynamic> map) {
    return BrandModel(
      id: map[fieldBrandId] as String?,
      name: map[fieldBrandName] as String,
    );
  }

  Map<String, dynamic> toJson() => toMap();

  factory BrandModel.fromJson(Map<String, dynamic> json) => BrandModel.fromMap(json);

}