import 'dart:convert';
import 'package:clinik/services/token_services.dart';
import 'package:clinik/utils/constants.dart';
import 'package:http/http.dart' as http;
import '../model/query_entry_model.dart';

class ReceptionistService {
  final String baseUrl = API_BASE_URL;
  final TokenServices tokenServices = TokenServices();

  Future<List<QueueEntryModel>> getQueue(String date) async {
    final token = await tokenServices.getToken();
    final uri = Uri.parse("$baseUrl/queue").replace(queryParameters: {'date': date});

    final res = await http.get(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((e) => QueueEntryModel.fromJson(e)).toList();
    } else {
      print(res.body);
      throw Exception("Failed to fetch queue");
    }
  }

  Future<QueueEntryModel> updateQueueStatus(int id, String status) async {
    final token = await tokenServices.getToken();
    final res = await http.patch(
      Uri.parse("$baseUrl/queue/$id"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({"status": status}),
    );

    if (res.statusCode == 200) {
      return QueueEntryModel.fromJson(jsonDecode(res.body));
    } else {
      print(res.body);
      throw Exception("Failed to update queue status");
    }
  }
}