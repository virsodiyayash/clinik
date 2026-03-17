import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/user_login_model.dart';
import '../utils/constants.dart';

class LoginServices{

  var baseUrl = API_BASE_URL;

  Future<http.Response> loginUser(UserLogin user) async{
    var res = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {
        "Content-Type" : "application/json",
        // "Authorization" : "Bearer $token"
      },
      body: jsonEncode(user.toJson()),
    );
    
    print("The response is : ${res.statusCode}");
    print("The body is : ${res.body}");

    if (res.statusCode == 200){
      return res;
    }
    else{
      print(res);
      throw Exception("Failed to add user");
    }
  }
}