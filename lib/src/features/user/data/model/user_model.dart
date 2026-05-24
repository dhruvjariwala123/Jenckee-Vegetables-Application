import 'package:equatable/equatable.dart';

import '../../domain/entities/user_entity.dart';

class UserModel extends Equatable {
  final String id;
  final String name;
  final String email;
  final int phoneNumber;
  final String address;
  final String area; // Changed from 'city' to 'area'
  final int pincode;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.area, // Changed from 'city' to 'area'
    required this.pincode,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "phone_number": phoneNumber,
      "address": address,
      "area": area, // Changed from 'city' to 'area'
      "pincode": pincode,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phoneNumber: json['phone_number'] as int,
      address: json['address'] as String,
      area: json['area'] as String, // Changed from 'city' to 'area'
      pincode: json['pincode'] as int,
    );
  }

  // New factory function to create UserModel from UserEntity
  factory UserModel.fromEntity(UserEntity userEntity) {
    return UserModel(
      id: userEntity.id,
      name: userEntity.name,
      email: userEntity.email,
      phoneNumber: userEntity.phoneNumber,
      address: userEntity.address,
      area: userEntity.area, // Changed from 'city' to 'area'
      pincode: userEntity.pincode,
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
