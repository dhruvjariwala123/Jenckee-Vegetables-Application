import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/user_model.dart';

class UserLocalDataSource {
  final SharedPreferences sharePref;

  UserLocalDataSource({required this.sharePref});

  Future<Either<Exception, void>> storeUserInfo(UserModel userModel) async {
    try {
      final isStored =
          await sharePref.setString("userData", jsonEncode(userModel.toJson()));
      if (isStored) {
        return const Right(null);
      }
      return Left(Exception("Can't save user data on device local storage"));
    } on Exception catch (e) {
      return Left(e);
    }
  }

  Future<Either<Exception, void>> removeUserInfo() async {
    try {
      await sharePref.remove("userData");
      return const Right(null);
    } on Exception catch (e) {
      return Left(e);
    }
  }

  Future<Either<Exception, UserModel>> fetchUserInfo() async {
    try {
      String? data = sharePref.getString("userData");
      if (data != null && data.trim() != "") {
        data = data.trim();
        UserModel userModel =
            UserModel.fromJson(jsonDecode(data) as Map<String, dynamic>);
        return Right(userModel);
      }
      return Left(Exception("User data not found"));
    } on Exception catch (e) {
      return Left(e);
    }
  }

  // New function to update user info
  Future<Either<Exception, void>> updateUserInfo(UserModel userModel) async {
    try {
      final isUpdated =
          await sharePref.setString("userData", jsonEncode(userModel.toJson()));
      if (isUpdated) {
        return const Right(null);
      }
      return Left(Exception("Can't update user data on device local storage"));
    } on Exception catch (e) {
      return Left(e);
    }
  }
}
