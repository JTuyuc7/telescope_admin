import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_model.freezed.dart';

part 'image_model.g.dart';

@freezed
class ImageModel with _$ImageModel {
  factory ImageModel({
    required String imageName,
    required String directoryName,
    required String downloadUrl,
  }) = _ImageModel;

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);

  @override
  // TODO: implement directoryName
  String get directoryName => throw UnimplementedError();

  @override
  // TODO: implement downloadUrl
  String get downloadUrl => throw UnimplementedError();

  @override
  // TODO: implement imageName
  String get imageName => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}

/*
  After you create the freezed class you need to run
  flutter pub run build_runner build
  at the root of the project to generate the necessary code for the freezed class.

  If you get an error, you'll probably need to add the missing @override annotations to the getters and the toJson method, as shown in the code above. After adding those, run the build_runner command again.
 */
