import 'dart:convert';

import 'package:clinik/model/user_model.dart';
import 'package:clinik/services/token_services.dart';
import 'package:get/get_connect/http/src/response/response.dart' as http;
import 'package:http/http.dart' as http hide Response;
import 'package:http/src/response.dart';

import '../utils/constants.dart';

class UserServices{

  var baseUrl = API_BASE_URL;

  TokenServices tokenServices = TokenServices();

  Future<Response> addUser(UserModel user) async{

    final token = await tokenServices.getToken();

    print("User Json is : ${user.toJson()}");

    var res = await http.post(
      Uri.parse("$baseUrl/admin/users"),
      headers: {
        "Content-Type" : "application/json",
        "Authorization" : "Bearer $token"
      },
      body: jsonEncode(user.toJson()),
    );

    if (res.statusCode == 201){
      return res;
    }
    else{
      print(res);
      throw Exception("Failed to add user");
    }
  }
  
  Future<Response> getUsers() async{
    final token = await tokenServices.getToken();
    
    var res = await http.get(
      Uri.parse("$baseUrl/admin/users"),
      headers: {
        "Content-Type" : "application/json",
        "Authorization" : "Bearer $token"
      }
    );

    if (res.statusCode == 200){
      return res;
    }
    else{
      print(res);
      throw Exception("Failed to fetch Users");
    }
  }
  
  Future<Response> getClinicInfo() async{
    final token = await tokenServices.getToken();

    var res = await http.get(
      Uri.parse("$baseUrl/admin/clinic"),
        headers: {
          "Content-Type" : "application/json",
          "Authorization" : "Bearer $token"
        }
    );

    if (res.statusCode == 200){
      return res;
    }
    else{
      print(res);
      throw Exception("Failed to fetch clinic info");
    }
  }

}