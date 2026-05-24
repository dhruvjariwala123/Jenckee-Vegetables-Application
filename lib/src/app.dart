import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/presentation/bloc/bloc/cart_bloc.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/presentation/pages/cart_screen.dart';
import 'package:jenckee_vegetables_first_app/src/features/product/presentation/bloc/bloc/product_bloc.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/presentation/bloc/user_bloc.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/presentation/screens/profile_screen.dart';

import 'core/service_locator.dart';
import 'core/theme/bloc/theme_bloc.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/screens/forget_password_screen.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/registration_screen.dart';
import 'features/home/presentation/pages/home_screen.dart';
import 'features/order/presentation/bloc/order_bloc.dart';
import 'features/user/domain/usecases/fetch_local_user_info_usecase.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Fetch user information asynchronously
  Future<String?> getUserId() async {
    final result =
        await ServiceManager.sl<FetchLocalUserInfoUsecase>().execute();
    return result.fold((l) => null, (r) => r.id);
  }

  @override
  Widget build(BuildContext context) {
    final sl = ServiceManager.sl;

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (context) => sl<AuthBloc>()),
        BlocProvider<ThemeBloc>(create: (context) => sl<ThemeBloc>()),
        BlocProvider<ProductBloc>(create: (context) => sl<ProductBloc>()),
        BlocProvider<CartBloc>(create: (context) => sl<CartBloc>()),
        BlocProvider<OrderBloc>(create: (context) => sl<OrderBloc>()),
        BlocProvider<UserBloc>(create: (context) => sl<UserBloc>()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Jenckee Vegetables App',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
              useMaterial3: true,
            ),
            darkTheme: ThemeData.dark(useMaterial3: true),
            themeMode: themeState is LightThemeState
                ? ThemeMode.light
                : ThemeMode.dark,
            initialRoute: "/",
            routes: {
              "/": (context) {
                return FutureBuilder(
                    future: getUserId(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      if (snapshot.data != null) {
                        return HomeScreen(userId: snapshot.data!);
                      } else {
                        return LoginScreen();
                      }
                    });
              },
              "/registeration": (context) => RegistrationScreen(),
              "/login": (context) => LoginScreen(),
              "/forgot-password": (context) => ForgotPasswordScreen(),
              "/cart": (context) => const CartScreen(),
              "/profile": (context) => const ProfileScreen(),
            },
          );
        },
      ),
    );
  }
}
