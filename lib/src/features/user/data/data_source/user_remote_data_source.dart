import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import '../model/user_model.dart';

class UserRemoteDataSource {
  final FirebaseFirestore firebaseFirestore;

  UserRemoteDataSource({required this.firebaseFirestore});

  Future<Either<Exception, void>> storeUserDetailsOnDB(
      {required UserModel userModel}) async {
    try {
      // Use 'set' to create a document with the specified userId as the document ID
      await firebaseFirestore
          .collection("users")
          .doc(userModel.id)
          .set(userModel.toJson());
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(e);
    }
  }

  Future<Either<Exception, UserModel>> getUserByEmail(
      {required String email}) async {
    try {
      QuerySnapshot querySnapshot = await firebaseFirestore
          .collection('users')
          .where('email', isEqualTo: email)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot document = querySnapshot.docs.first;
        UserModel userModel =
            UserModel.fromJson(document.data() as Map<String, dynamic>);
        return Right(userModel);
      } else {
        return Left(Exception('User not found'));
      }
    } on FirebaseException catch (e) {
      return Left(e);
    }
  }

  Future<Either<Exception, UserModel>> fetchUserInfo(String userId) async {
    try {
      // Query the Firestore collection 'users' where the 'id' field matches the userId
      QuerySnapshot querySnapshot = await firebaseFirestore
          .collection('users')
          .where('id', isEqualTo: userId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        // Get the first matching document
        DocumentSnapshot document = querySnapshot.docs.first;

        // Convert document data to UserModel
        UserModel userModel =
            UserModel.fromJson(document.data() as Map<String, dynamic>);
        return Right(userModel);
      } else {
        return Left(Exception('User not found'));
      }
    } on FirebaseException catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<Exception, UserModel>> updateUserData(UserModel user) async {
    try {
      DocumentReference docRef =
          firebaseFirestore.collection('users').doc(user.id);

      await docRef.update(user.toJson());

      return Right(user);
    } catch (e) {
      return Left(Exception('Failed to update user: $e'));
    }
  }
}
