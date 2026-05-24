import 'package:dartz/dartz.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/data/data_source/cart_remote_data_source.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/data/model/cart_model.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/data/data_source/user_local_data_source.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/data/data_source/user_remote_data_source.dart';
import 'package:uuid/uuid.dart';

import '../../../user/domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_source/auth_remote_data_source.dart';
import '../../../user/data/model/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final CartRemoteDataSource cartRemoteDataSource;
  final UserRemoteDataSource userRemoteDataSource;
  final UserLocalDataSource userLocalDataSource;
  final Uuid uuid;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.cartRemoteDataSource,
    required this.userRemoteDataSource,
    required this.userLocalDataSource,
    required this.uuid,
  });

  @override
  Future<Either<Exception, void>> logOutUser() async {
    remoteDataSource.logOutUser();
    final result = await userLocalDataSource.removeUserInfo();
    return result.fold((left) => Left(left), (right) => Right(right));
  }

  @override
  Future<Either<Exception, void>> loginUser(
      {required String email, required String password}) async {
    final result =
        await remoteDataSource.loginUser(email: email, password: password);
    UserModel data;
    bool isLoginSuccess = await result.fold((l) => false, (r) async {
      final result1 = await userRemoteDataSource.getUserByEmail(email: email);
      return result1.fold((left) => false, (right) async {
        data = right;
        final result2 = await userLocalDataSource.storeUserInfo(data);
        return result2.fold((l) => false, (right) => true);
      });
    });

    if (!isLoginSuccess) {
      return Left(Exception("login error"));
    } else {
      return const Right(null);
    }
  }

  @override
  Future<Either<Exception, void>> registerUser({
    required String email,
    required String password,
    required String name,
    required int phoneNumber,
    required String address,
    required String area,
    required int pinecode,
  }) async {
    final result =
        await remoteDataSource.registerUser(email: email, password: password);
    return result.fold((left) async => Left(left), (right) async {
      final user = right.user;
      if (user != null) {
        final UserModel userModel = UserModel(
          id: user.uid,
          name: name,
          email: email,
          phoneNumber: phoneNumber,
          address: address,
          area: area,
          pincode: pinecode,
        );
        await cartRemoteDataSource.createCart(
            CartModel(id: uuid.v4(), userId: userModel.id, products: const []));
        await userRemoteDataSource.storeUserDetailsOnDB(userModel: userModel);
        await userLocalDataSource.storeUserInfo(userModel);
      }
      return const Right(null);
    });
  }

  @override
  Future<Either<Exception, void>> forgotPassword({required String email}) {
    return remoteDataSource.forgotPassword(email: email.trim());
  }
}

//
