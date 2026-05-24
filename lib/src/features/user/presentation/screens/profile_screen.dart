import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jenckee_vegetables_first_app/src/core/uitls/show_normal_snackbar.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/presentation/bloc/user_bloc.dart';
import '../../../../core/shared/widgets/my_text_field.dart';
import '../../domain/entities/user_entity.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  // void dispose() {
  //   _nameController.dispose();
  //   _phoneNumberController.dispose();
  //   _pincodeController.dispose();
  //   _areaController.dispose();
  //   _addressController.dispose();
  //   super.dispose();
  // }

  Future<String?> getUserId() async {
    final result = await BlocProvider.of<UserBloc>(context)
        .fetchLocalUserInfoUsecase
        .execute();
    return result.fold((l) => null, (r) => r.id);
  }

  Future<UserEntity?> getUserData() async {
    final userId = await getUserId();
    if (userId == null) return null;

    final data = await BlocProvider.of<UserBloc>(context)
        .fetchRemoteUserInfoUsecase
        .execute(userId);

    return data.fold((left) => null, (right) => right);
  }

  // void _loadUserData(UserEntity user) {
  //   if (_isDataLoaded) return; // Ensure this runs only once
  //   setState(() {
  //     _nameController.text = user.name;
  //     _phoneNumberController.text = user.phoneNumber.toString();
  //     _pincodeController.text = user.pincode.toString();
  //     _areaController.text = user.area;
  //     _addressController.text = user.address;
  //     _isDataLoaded = true; // Mark data as loaded
  //   });
  // }

  void _saveProfile(UserEntity user) {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FutureBuilder<UserEntity?>(
        future: getUserData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData && snapshot.data != null) {
            return _buildProfileForm(snapshot.data!);
          }
          return const Center(child: Text("Data Not Found"));
        },
      ),
    );
  }

  Widget _buildProfileForm(UserEntity user) {
    final TextEditingController nameController = TextEditingController()
      ..text = user.name;
    final TextEditingController phoneNumberController = TextEditingController()
      ..text = user.phoneNumber.toString();
    final TextEditingController pincodeController = TextEditingController()
      ..text = user.pincode.toString();
    final TextEditingController areaController = TextEditingController()
      ..text = user.area;
    final TextEditingController addressController = TextEditingController()
      ..text = user.address;
    double? textFieldMaxWidth =
        MediaQuery.of(context).size.width > 600 ? 550 : null;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              MyTextFormField(
                text: 'Name',
                controller: nameController,
                icon: Icons.person,
                maxWidth: textFieldMaxWidth,
                isSecure: false,
              ),
              const SizedBox(height: 20),
              MyTextFormField(
                text: 'Phone Number',
                controller: phoneNumberController,
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                maxWidth: textFieldMaxWidth,
                isSecure: false,
              ),
              const SizedBox(height: 20),
              MyTextFormField(
                text: 'Pincode',
                controller: pincodeController,
                icon: Icons.location_pin,
                keyboardType: TextInputType.number,
                maxWidth: textFieldMaxWidth,
                isSecure: false,
              ),
              const SizedBox(height: 20),
              MyTextFormField(
                text: 'Area',
                controller: areaController,
                icon: Icons.location_city,
                maxWidth: textFieldMaxWidth,
                isSecure: false,
              ),
              const SizedBox(height: 20),
              MyTextFormField(
                text: 'Address',
                controller: addressController,
                icon: Icons.home,
                maxWidth: textFieldMaxWidth,
                isSecure: false,
              ),
              const SizedBox(height: 20),
              Center(
                child: BlocConsumer<UserBloc, UserState>(
                  listener: (context, state) {
                    if (state is UserUpdateSuccessState) {
                      showNormalSnackBar(
                        context: context,
                        content: const Text("Data Updated Successfully"),
                        backColor: Colors.green,
                      );
                      setState(() {});
                    } else if (state is UserUpdateErrorState) {
                      showNormalSnackBar(
                        context: context,
                        content: const Text("Error while updating data"),
                        backColor: Colors.red,
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is UserUpdateLoadingState) {
                      return ElevatedButton(
                        onPressed: () {},
                        child: const CircularProgressIndicator(),
                      );
                    }
                    return ElevatedButton(
                      onPressed: () {
                        final name = nameController.text;
                        final phoneNumber = phoneNumberController.text;
                        final address = addressController.text;
                        final area = areaController.text;
                        final pincode = pincodeController.text;

                        if (name.isEmpty ||
                            phoneNumber.isEmpty ||
                            address.isEmpty ||
                            area.isEmpty ||
                            pincode.isEmpty ||
                            int.tryParse(phoneNumber) == null ||
                            int.tryParse(pincode) == null) {
                          showNormalSnackBar(
                              context: context,
                              content: const Text("Please enter valid data"),
                              backColor: Colors.red);
                          return;
                        }

                        final updatedUser = UserEntity(
                          id: user.id,
                          name: name,
                          email: user.email,
                          phoneNumber: int.parse(phoneNumber),
                          address: address,
                          area: area,
                          pincode: int.parse(pincode),
                        );

                        BlocProvider.of<UserBloc>(context)
                            .add(UpdateUserEvent(updatedUser));
                      },
                      child: const Text('Save'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
