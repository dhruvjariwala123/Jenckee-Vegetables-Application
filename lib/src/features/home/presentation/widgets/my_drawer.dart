import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/uitls/show_aleart_dialog.dart';
import '../../../../core/uitls/show_normal_snackbar.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class MyDrawer extends StatefulWidget {
  MyDrawer({super.key, required this.showHome});
  bool showHome;

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  @override
  void showLogOutConfirmDialog() {
    TextEditingController controller = TextEditingController();
    String text = "Confirm To Log Out";
    showDialog(
      context: context,
      builder: (context) {
        return MyShowAlertDialogBox(
          text: text,
          onOk: () {
            Navigator.of(context).pop();
            BlocProvider.of<AuthBloc>(context).add(LogOutEvent());
          },
          onCancle: () {
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LogOutSuccessState) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            "/login",
            (route) => false,
          );
          print("logout successful");
        }
        if (state is LogOutFailureState) {
          showNormalSnackBar(
              context: context,
              content: Text("Log out failed"),
              backColor: Colors.red);
        }
      },
      builder: (context, state) {
        return Drawer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DrawerHeader(
              //   child: Center(
              //       child: ClipRRect(
              //     borderRadius: BorderRadius.circular(180),
              //     child: Container(
              //         padding: EdgeInsets.all(10),
              //         decoration: BoxDecoration(
              //           color: Colors.white54,
              //         ),
              //         child: Icon(
              //           Icons.person,
              //           color: Colors.grey.shade800,
              //           size: 100,
              //         )),
              //   )),
              // ),
              SizedBox(
                height: 20,
              ),
              widget.showHome
                  ? ListTile(
                      onTap: () {
                        Navigator.of(context).pushNamed("/");
                      },
                      leading: Icon(Icons.home),
                      title: Text("Home"),
                    )
                  : SizedBox(),
              ListTile(
                onTap: () {
                  Navigator.pushNamed(context, "/profile");
                },
                leading: Icon(Icons.person),
                title: Text("Profile"),
              ),
              ListTile(
                onTap: () {
                  showLogOutConfirmDialog();
                },
                leading: Icon(Icons.logout),
                title: Text("Log Out"),
              ),
            ],
          ),
        );
      },
    );
  }
}
