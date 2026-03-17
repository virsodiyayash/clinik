import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../model/doctor_queue_model.dart';
import '../services/doctor_queue_service.dart';

class DoctorQueueController extends GetxController {
  var isLoading = false.obs;
  var queueList = <DoctorQueue>[].obs;
  final DoctorQueueService service = DoctorQueueService();

  final medicineNameController = TextEditingController();
  final dosageController = TextEditingController();
  final durationController = TextEditingController();
  final prescriptionNotesController = TextEditingController();

  // Report TextEditingControllers
  final diagnosisController = TextEditingController();
  final testController = TextEditingController();
  final remarksController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchQueue();
  }


  void fetchQueue() async {
    try {
      isLoading.value = true;
      final result = await service.fetchTodayQueue();
      print("The result is : $result");
      queueList.value = result;
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void submitPrescription(int appointmentId) async {
    try {
      await service.addPrescription(
        appointmentId: appointmentId,
        medicines: [
          {
            "name": medicineNameController.text,
            "dosage": dosageController.text,
            "duration": durationController.text,
          }
        ],
        notes: prescriptionNotesController.text,
      );

      // Clear controllers
      medicineNameController.clear();
      dosageController.clear();
      durationController.clear();
      prescriptionNotesController.clear();

      Get.snackbar("Success", "Prescription added successfully");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void submitReport({
    required int appointmentId,
  }) async {
    try{
      await service.addReport(
        appointmentId: appointmentId,
        diagnosis: diagnosisController.text,
        testRecommended: testController.text,
        remarks: remarksController.text,
      );
      diagnosisController.clear();
      testController.clear();
      remarksController.clear();

      Get.snackbar("Success", "Report added successfully");

    } catch (e) {
      print(e.toString());
    }
  }
}