import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../User_Model/UserModel.dart';
class UserService{

  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<UserModel> getUserData() async{

    String uid = auth.currentUser!.uid;

    DocumentSnapshot doc =
    await firestore.collection("users").doc(uid).get();

    return UserModel.fromMap(doc.data() as Map<String,dynamic>);
  }

}