import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/user_login_controller.dart';
import '../model/user_login_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  UserLoginController controller = Get.find<UserLoginController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("login screen"),
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Card(
          child: Column(
            children: [
              TextFormField(
                controller: controller.UserNameCntroller,
                decoration: InputDecoration(
                    hintText: "Enter UserName",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15)
                    )
                ),
              ),

              TextFormField(
                controller: controller.PasswordController,
                decoration: InputDecoration(
                    hintText: "Enter Password",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15)
                    )
                ),
              ),

              Row(
                children: [
                  ElevatedButton(onPressed: () {
                    UserLogin user = UserLogin(
                        Email: controller.UserNameCntroller.text,
                        Password: controller.PasswordController.text
                    );

                    controller.loginUser(user);
                  }, child: Text("Login"))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
