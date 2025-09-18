import 'package:cloud_firestore/cloud_firestore.dart';
import 'model.dart';
import '../models/shoe.dart';
import '../models/shoe1.dart';

class DatabaseHelper {
  final CollectionReference collection =
      FirebaseFirestore.instance.collection(Shoe.collectionName);
  //insert
  Future<DocumentReference> insertProduct(Shoe shoe) {
    return collection.add(shoe.toJson());
  }

  

  //update
  void updateProduct(Product product) async {
    await collection.doc(product.referenceId).update(product.toJson());
  }

  //delete
  void deleteProduct(Product product) async {
    await collection.doc(product.referenceId).delete();
  }

  //get all documents from collection
  Stream<QuerySnapshot> getStream() {
    return collection.snapshots();
  }

  Future<QuerySnapshot> searchProduct(String keyValue) {
    return collection.where(Shoe.colName, isEqualTo: keyValue).get();
  }

  

  
}
