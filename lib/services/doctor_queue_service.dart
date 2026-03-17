import 'dart:convert';
import 'package:clinik/services/token_services.dart';
import 'package:http/http.dart' as http;
import '../model/doctor_queue_model.dart';
import '../utils/constants.dart';

class DoctorQueueService {
  var baseUrl = API_BASE_URL;
  TokenServices tokenServices = TokenServices();

  Future<List<DoctorQueue>> fetchTodayQueue() async {

    final token = await tokenServices.getToken();

    var res = await http.get(
      Uri.parse("$baseUrl/doctor/queue"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    print("Response Status: ${res.statusCode}");
    print("Response Body: ${res.body}");

    if (res.statusCode == 200) {
      List<dynamic> body = jsonDecode(res.body);
      List<DoctorQueue> queue = body
          .map((dynamic item) => DoctorQueue.fromJson(item))
          .toList();
      return queue;
    } else if (res.statusCode == 401) {
      throw Exception("Token missing or invalid");
    } else if (res.statusCode == 403) {
      throw Exception("Forbidden");
    } else {
      throw Exception("Failed to load queue");
    }
  }


  Future<void> addPrescription({
    required int appointmentId,
    required List<Map<String, String>> medicines,
    String? notes,
  }) async {

    final token = await tokenServices.getToken();

    var res = await http.post(
      Uri.parse("$baseUrl/prescriptions/$appointmentId"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "medicines": medicines,
        "notes": notes ?? "",
      }),
    );

    if (res.statusCode != 200) {
      throw Exception("Failed to add prescription: ${res.body}");
    }
  }

  Future<void> addReport({
    required int appointmentId,
    required String diagnosis,
    String? testRecommended,
    String? remarks,
  }) async {

    final token = await tokenServices.getToken();

    var res = await http.post(
      Uri.parse("$baseUrl/reports/$appointmentId"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "diagnosis": diagnosis,
        "testRecommended": testRecommended ?? "",
        "remarks": remarks ?? "",
      }),
    );

    if (res.statusCode != 200) {
      throw Exception("Failed to add report: ${res.body}");
    }
  }
}