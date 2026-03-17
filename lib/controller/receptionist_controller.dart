import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/query_entry_model.dart';
import '../services/receptionist_services.dart';

class ReceptionistController extends GetxController {
  TextEditingController dateController = TextEditingController();
  var isLoading = false.obs;
  var queueList = <QueueEntryModel>[].obs;

  final ReceptionistService service = ReceptionistService();

  void fetchQueue(String date) async {
    try {
      isLoading.value = true;
      final data = await service.getQueue(date);
      queueList.value = data;
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch queue");
    } finally {
      isLoading.value = false;
    }
  }

  void updateStatus(int id, String status) async {
    try {
      isLoading.value = true;
      final updated = await service.updateQueueStatus(id, status);
      int index = queueList.indexWhere((q) => q.id == id);
      if (index != -1) queueList[index] = updated;
      queueList.refresh();
      Get.snackbar("Success", "Queue status updated");
    } catch (e) {
      Get.snackbar("Error", "Failed to update queue status");
    } finally {
      isLoading.value = false;
    }
  }
}