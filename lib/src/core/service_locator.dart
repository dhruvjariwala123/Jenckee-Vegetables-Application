import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:get_it/get_it.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/data/data_source/cart_remote_data_source.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/repositories/cart_repository.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/usecases/add_product_to_cart_usecase.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/usecases/create_cart_usecase.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/usecases/delete_product_from_cart.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/usecases/fetch_cart_usecase.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/usecases/update_cart_usecase.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/presentation/bloc/bloc/cart_bloc.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/data/data_source/order_data_source.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/data/repositories/order_repository_impl.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/domain/usecases/fetch_order_schedule_useCase.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/domain/usecases/place_order_usecase.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/presentation/bloc/order_bloc.dart';
import 'package:jenckee_vegetables_first_app/src/features/product/data/data_source/product_remote_data_source.dart';
import 'package:jenckee_vegetables_first_app/src/features/product/data/repositories/product_repository_impl.dart';
import 'package:jenckee_vegetables_first_app/src/features/product/domain/repositories/product_repository.dart';
import 'package:jenckee_vegetables_first_app/src/features/product/domain/usecases/fetch_products_usecase.dart';
import 'package:jenckee_vegetables_first_app/src/features/product/presentation/bloc/bloc/product_bloc.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/data/data_source/user_local_data_source.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/data/data_source/user_remote_data_source.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/data/repositories/user_repository_impl.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/domain/repositories/user_repository.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/domain/usecases/fetch_remote_user_info_usecase.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/domain/usecases/update_user_info_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../features/auth/data/data_source/auth_remote_data_source.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/domain/usecases/forgot_password_usecase.dart';
import '../features/auth/domain/usecases/login_usecase.dart';
import '../features/auth/domain/usecases/logout_usecase.dart';
import '../features/auth/domain/usecases/registration_usecase.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';

import '../features/order/domain/repositories/order_repository.dart';
import '../features/user/domain/usecases/fetch_local_user_info_usecase.dart';
import '../features/user/presentation/bloc/user_bloc.dart';
import 'network_service.dart';
import 'theme/bloc/theme_bloc.dart';

class ServiceManager {
  static final sl = GetIt.instance;
  static Future<void> setupServices() async {
    FirebaseAuth firebaseAuth = FirebaseAuth.instance;
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    sl
      ..registerSingleton(firebaseAuth)
      ..registerSingleton(firebaseFirestore)
      ..registerSingleton<Uuid>(const Uuid())
      ..registerSingleton(Connectivity())
      ..registerSingleton(NetworkService(connectivity: sl<Connectivity>()))
      ..registerSingleton(await SharedPreferences.getInstance())

      //Register Data Sources
      ..registerSingleton(AuthRemoteDataSource(
          firebaseAuth: sl<FirebaseAuth>(),
          firebaseFirestore: sl<FirebaseFirestore>()))
      ..registerSingleton(
          ProductRemoteDataSource(firebaseFirestore: sl<FirebaseFirestore>()))
      ..registerSingleton(
          CartRemoteDataSource(firestore: sl<FirebaseFirestore>()))
      ..registerSingleton(OrderDataSource(firestore: sl<FirebaseFirestore>()))
      ..registerSingleton(
          UserLocalDataSource(sharePref: sl<SharedPreferences>()))
      ..registerSingleton(
          UserRemoteDataSource(firebaseFirestore: sl<FirebaseFirestore>()))

      //Register repositories
      ..registerSingleton<AuthRepository>(AuthRepositoryImpl(
        remoteDataSource: sl<AuthRemoteDataSource>(),
        cartRemoteDataSource: sl<CartRemoteDataSource>(),
        userRemoteDataSource: sl<UserRemoteDataSource>(),
        userLocalDataSource: sl<UserLocalDataSource>(),
        uuid: sl<Uuid>(),
      ))
      ..registerSingleton<UserRepository>(UserRepositoryImpl(
        localDataSource: sl<UserLocalDataSource>(),
        remoteDataSource: sl<UserRemoteDataSource>(),
      ))
      ..registerSingleton<ProductRepository>(ProductRepositoryImpl(
          remoteDataSource: sl<ProductRemoteDataSource>()))
      ..registerSingleton<CartRepository>(
          CartRepositoryImpl(sl<CartRemoteDataSource>()))
      ..registerSingleton<OrderRepository>(OrderRepositoryImpl(
          dataSource: sl<OrderDataSource>(),
          cartRemoteDataSource: sl<CartRemoteDataSource>()))

      //Register use cases
      ..registerSingleton(LoginUsecase(sl<AuthRepository>()))
      ..registerSingleton(RegistrationUsecase(sl<AuthRepository>()))
      ..registerSingleton(LogOutUsecase(sl<AuthRepository>()))
      ..registerSingleton(ForgotPasswordUsecase(sl<AuthRepository>()))
      ..registerSingleton(FetchLocalUserInfoUsecase(sl<UserRepository>()))
      ..registerSingleton(FetchProductsUsecase(sl<ProductRepository>()))
      ..registerSingleton(CreateCartUsecase(sl<CartRepository>()))
      ..registerSingleton(UpdateCartUsecase(sl<CartRepository>()))
      ..registerSingleton(FetchCartUsecase(sl<CartRepository>()))
      ..registerSingleton(AddProductToCartUsecase(sl<CartRepository>()))
      ..registerSingleton(DeleteProductFromCartUsecase(sl<CartRepository>()))
      ..registerSingleton(FetchOrderScheduleUseCase(sl<OrderRepository>()))
      ..registerSingleton(PlaceOrderUsecase(sl<OrderRepository>()))
      ..registerSingleton(FetchRemoteUserInfoUsecase(sl<UserRepository>()))
      ..registerSingleton(UpdateUserInfoUsecase(sl<UserRepository>()))
      //Register Blocs
      ..registerFactory<AuthBloc>(() => AuthBloc(
            logOutUsecase: sl<LogOutUsecase>(),
            loginUsecase: sl<LoginUsecase>(),
            registrationUsecase: sl<RegistrationUsecase>(),
            fetchUserInfoUsecase: sl<FetchLocalUserInfoUsecase>(),
            forgetPasswordUsecase: sl<ForgotPasswordUsecase>(),
          ))
      ..registerFactory<ThemeBloc>(() => ThemeBloc())
      ..registerFactory<ProductBloc>(
          () => ProductBloc(fetchProductsUsecase: sl<FetchProductsUsecase>()))
      ..registerFactory<CartBloc>(
        () => CartBloc(
            createCartUsecase: sl<CreateCartUsecase>(),
            fetchCartUsecase: sl<FetchCartUsecase>(),
            updateCartUsecase: sl<UpdateCartUsecase>(),
            addProductToCartUsecase: sl<AddProductToCartUsecase>(),
            deleteProductFromCartUsecase: sl<DeleteProductFromCartUsecase>()),
      )
      ..registerFactory<OrderBloc>(
        () => OrderBloc(
            fetchOrderScheduleUseCase: sl<FetchOrderScheduleUseCase>(),
            placeOrderUsecase: sl<PlaceOrderUsecase>()),
      )
      ..registerFactory<UserBloc>(
        () => UserBloc(
          fetchLocalUserInfoUsecase: sl<FetchLocalUserInfoUsecase>(),
          fetchRemoteUserInfoUsecase: sl<FetchRemoteUserInfoUsecase>(),
          updateUserInfoUsecase: sl<UpdateUserInfoUsecase>(),
        ),
      );
  }
}
