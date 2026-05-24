import 'package:equatable/equatable.dart';
import '../../data/model/user_model.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final int phoneNumber;
  final String address;
  final String area; // Changed from 'city' to 'area'
  final int pincode;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.area, // Changed from 'city' to 'area'
    required this.pincode,
  });

  factory UserEntity.fromUserModel(UserModel userModel) {
    return UserEntity(
      id: userModel.id,
      name: userModel.name,
      email: userModel.email,
      phoneNumber: userModel.phoneNumber,
      address: userModel.address,
      area: userModel.area, // Changed from 'city' to 'area'
      pincode: userModel.pincode,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        phoneNumber,
        address,
        area, // Changed from 'city' to 'area'
        pincode,
      ];
}
