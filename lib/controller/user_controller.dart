import 'dart:convert';

import 'package:clinik/model/user_model.dart';
import 'package:clinik/services/user_services.dart';
import 'package:clinik/view/dashboard.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class UserController extends GetxController {

  TextEditingController UserNameCntroller = TextEditingController();
  TextEditingController PasswordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  var isLoading = false.obs;

  var roles = ["doctor", "patient", "receptionist"];
  var selectedRole = "doctor".obs;

  var users = <UserModel>[].obs;

  var clinicInfo = <String, dynamic>{}.obs;

  UserServices userServices = UserServices();

  @override
  void onInit() {
    super.onInit();
    getUsers();
    fetchClinikInfo();
  }

  void addUser(UserModel user) async {
    try {

      isLoading.value = true;

      final res = await userServices.addUser(user);

      final body = jsonDecode(res.body);

      print("The body is : $body");

      getUsers();

      Get.off(AdminDashboard());

    } catch (e) {
      print("Error while adding user $e");
    }

    finally{
      UserNameCntroller.clear();
      PasswordController.clear();
      emailController.clear();
      phoneController.clear();
      isLoading.value = false;
    }
  }

  void getUsers() async {
    try {

      isLoading.value = true;

      final res = await userServices.getUsers();

      final body = jsonDecode(res.body);

      List data = body;

      print("The data is $data");

      users.value = data.map((e) => UserModel.fromJson(e)).toList();

    } catch (e) {
      print("Error fetching users $e");
    }

    finally{
      isLoading.value = false;
    }
  }

  void fetchClinikInfo() async{
    try{
      isLoading.value = true;

      final res = await userServices.getClinicInfo();
      final body = jsonDecode(res.body);
      clinicInfo.value = body;
      print("The body is : $body");
    }
    catch(e){
      print("Error while fetching clinic info $e");
    }
    finally{
      isLoading.value = false;
    }
  }
}