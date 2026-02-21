import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shop_t/models/telescope.dart';

import '../models/brand_model.dart';

class DBHelpers {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static const String collectionAdmin = 'admins';
  static const String collectionTelescope = 'telescopes';

  static Future<bool> isAdmin(String uid) async {
    DocumentSnapshot doc = await _db.collection(collectionAdmin).doc(uid).get();
    return doc.exists;
  }

  static Future<void> addBrand(BrandModel brandData) {
    final doc = _db.collection(collectionBrand).doc();
    brandData.id = doc.id; // Set the ID to the document ID
    return doc.set(brandData.toMap());
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getAllBrands() {
    // QuerySnapshot snapshot = await _db.collection(collectionBrand).get();
    return _db.collection(collectionBrand).snapshots();
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getAllTelescopes() {
    return _db.collection(collectionTelescope).snapshots();
  }

  static Future<void> addTelescope(Telescope telescopeData) {
    final doc = _db.collection(collectionTelescope).doc();
    telescopeData.id = doc.id; // Set the ID to the document ID

    return doc.set(telescopeData.toJson());
  }

  static Future<void> updateTelescopeField(String id, Map<String, dynamic> map) {
    return _db.collection(collectionTelescope).doc(id).update(map);
  }
    // DocumentReference docRef = _db.collection(collectionTelescope).doc(id);
    //
    // // Update the specific field
    // await docRef.update({fieldName: newValue});
    //
    // // Fetch the updated document
    // DocumentSnapshot updatedDoc = await docRef.get();
    //
    // // Return the updated telescope object
    // return Telescope.fromJson(updatedDoc.data() as Map<String, dynamic>);
}
