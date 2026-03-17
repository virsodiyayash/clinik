import "dart:convert";

import "package:clinik/view/dashboard.dart";
import "package:clinik/view/doctor_pages/doctor_queue_page.dart";
import "package:clinik/view/login_screen.dart";
import "package:clinik/view/patient_pages/appointment_view.dart";
import "package:clinik/view/receptionist_pages/queue_view_page.dart";
import "package:flutter/cupertino.dart";
import "package:get/get.dart";
import "package:jwt_decoder/jwt_decoder.dart";

import "../model/user_login_model.dart";
import "../services/login_services.dart";
import "../services/token_services.dart";

class UserLoginController extends GetxController{
  TextEditingController UserNameCntroller = TextEditingController();
  TextEditingController PasswordController = TextEditingController();
  TokenServices tokenServices = TokenServices();
  var isLoading = false.obs;
  Map<String , dynamic> ans = RxMap();

  LoginServices loginServices = LoginServices();

  void loginUser(UserLogin user) async{
    try{
      final res = await loginServices.loginUser(user);

      final body = jsonDecode(res.body);
      print(body);

      final gettedUser = body['user'];
      print("The token is : ${body['token']} ");
      print("The user is : ${body['user']}");
      tokenServices.saveToken(body['token']);
      ans = JwtDecoder.decode(body['token']);
      print("The answer is : $ans");
      Get.snackbar("Successful", "User logged in successful");

      if(gettedUser['role'] == "admin"){
        Get.to(AdminDashboard());
      }
      else if(gettedUser['role'] == "doctor"){
        Get.to(() => DoctorQueuePage());
      }
      else if(gettedUser['role'] == "patient"){
          Get.to(() => AppointmentView());
      }
      else if(gettedUser['role'] == 'receptionist'){
          Get.to(() => QueuePage());
      }
      else{
        Get.snackbar("Unauthorized", "You are not authorized to login");
        Get.to(LoginScreen());
      }
    }
    catch(e){
      print("Error while login $e");
    }
  }
}