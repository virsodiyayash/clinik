import 'dart:async';

import 'package:clinik/view/dashboard.dart';
import 'package:clinik/view/login_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/user_login_controller.dart';
import '../services/token_services.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool isLoggedIn = false;

  TokenServices tokenServices = TokenServices();

  void checkLogin() async{
    UserLoginController controller = Get.put(UserLoginController());
    isLoggedIn = await tokenServices.hasToken();

    Timer(Duration(seconds: 3), () {
      print("Entered time object");
      if(isLoggedIn){
        Get.to(AdminDashboard());
      }
      else{
        print("Go to  login screen");
        Get.to(LoginScreen());
      }
    },);
  }


  @override
  void initState() {
    super.initState();
    checkLogin();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Splash Screen"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Text(
          "Splash Screen",
          style: TextStyle(
              fontSize: 20,
              color: Colors.red,
              fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }
}
