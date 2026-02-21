import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:shop_t/models/brand_model.dart';
import 'package:shop_t/models/image_model.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../db/db_helpers.dart';
import '../models/telescope.dart';
import '../utils/constants.dart';

class TelescopeProvider extends ChangeNotifier {
  List<BrandModel> brandList = [];
  List<Telescope> telescopeList = [];

  Future<void> addBrand(String brandName) {
    final brand = BrandModel(name: brandName);
    return DBHelpers.addBrand(brand);
  }

  getAllBrands() {
    DBHelpers.getAllBrands().listen((snapshot) {
      // brandList = snapshot.docs.map((doc) => BrandModel.fromMap(doc.data())).toList();
      brandList = List.generate(
        snapshot.docs.length,
        (index) => BrandModel.fromMap(snapshot.docs[index].data()),
      );
      notifyListeners();
    });
  }

  getAllTelescopes() {
    DBHelpers.getAllTelescopes().listen((snapshot) {
      // brandList = snapshot.docs.map((doc) => BrandModel.fromMap(doc.data())).toList();
      telescopeList = List.generate(
        snapshot.docs.length,
        (index) => Telescope.fromJson(snapshot.docs[index].data()),
      );
      notifyListeners();
    });
  }

  Future<ImageModel> uploadImage(String filePath) async {
    final String imageName = 'image_${DateTime.now().millisecondsSinceEpoch}';
    final photoRef = FirebaseStorage.instance.ref().child(
      '$telescopeDirectory$imageName',
    );

    // Convert to absolute path and verify file exists
    final file = File(filePath).absolute;

    if (!file.existsSync()) {
      throw Exception('File does not exist at path: ${file.path}');
    }

    final uploadTask = photoRef.putFile(file);
    final snapshot = await uploadTask.whenComplete(() => null);
    final String downloadUrl = await snapshot.ref.getDownloadURL();

    return ImageModel(
      imageName: imageName,
      directoryName: telescopeDirectory,
      downloadUrl: downloadUrl,
    );
  }

  Future<void> addTelescope(Telescope telescope) async {
    await DBHelpers.addTelescope(telescope);
  }

  Telescope getTelescopeById(String id) {
    // This method is not implemented in DBHelpers, so we need to implement it here
    // final snapshot = await FirebaseFirestore.instance
    //     .collection(DBHelpers.collectionTelescope)
    //     .doc(id)
    //     .get();
    //
    // if (!snapshot.exists) {
    //   throw Exception('Telescope with ID $id not found');
    // }
    //
    // return Telescope.fromJson(snapshot.data()!);
    return telescopeList.firstWhere((telescope) => telescope.id == id);
  }

  Future<void> updateTelescopeField(
    String id,
    String field,
    dynamic value,
  ) async {
    return DBHelpers.updateTelescopeField(id, {field: value});
  }

  Future<void> deleteImage(String telescopeId, ImageModel image) async {
    // Delete from Firebase Storage
    final photoRef = FirebaseStorage.instance.ref().child(
      '${image.directoryName}${image.imageName}',
    );
    await photoRef.delete();

    // Remove from telescope's image list and update in Firestore
    // final telescope = getTelescopeById(telescopeId);
    // telescope.images.removeWhere((img) => img.imageName == image.imageName);
    //
    // await updateTelescopeField(
    //   telescopeId,
    //   'images',
    //   toImageMapList(telescope.images),
    // );
  }
}
