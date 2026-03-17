import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http/src/response.dart';

import '../model/appoint_model.dart';
import '../services/token_services.dart';
import '../utils/constants.dart';

class AppointmentServices {
  var baseUrl = API_BASE_URL;
  TokenServices tokenServices = TokenServices();

  Future<Response> createAppointment(AppointmentModel appointment) async {
    final token = await tokenServices.getToken();

    var res = await http.post(
      Uri.parse("$baseUrl/appointments"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
      body: jsonEncode(appointment.toJson()),
    );

    if (res.statusCode == 200 || res.statusCode == 201) {
      return res;
    } else {
      print(res.body);
      throw Exception("Failed to create appointment");
    }
  }

  Future<List<AppointmentModel>> getMyAppointments() async {
    final token = await tokenServices.getToken();

    var res = await http.get(
      Uri.parse("$baseUrl/appointments/my"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
    );

    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => AppointmentModel.fromJson(e)).toList();
    } else {
      print(res.body);
      throw Exception("Failed to fetch appointments");
    }
  }

  Future<AppointmentModel> getAppointmentById(int id) async {
    final token = await tokenServices.getToken();

    var res = await http.get(
      Uri.parse("$baseUrl/appointments/$id"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
    );

    if (res.statusCode == 200) {
      print("The body of single appointment is : ${res.body}");
      return AppointmentModel.fromJson(jsonDecode(res.body));
    } else {
      print(res.body);
      throw Exception("Failed to fetch appointment");
    }
  }
}