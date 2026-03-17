import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/doctor_queue_controller.dart';

class DoctorQueuePage extends StatelessWidget {
  final DoctorQueueController controller = Get.put(DoctorQueueController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Today's Queue")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.queueList.isEmpty) {
          return const Center(child: Text("No patients in queue today"));
        }

        return ListView.builder(
          itemCount: controller.queueList.length,
          itemBuilder: (context, index) {
            final queue = controller.queueList[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(queue.tokenNumber.toString()),
                ),
                title: Text(queue.patientName),
                subtitle: Text("Status: ${queue.status}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.medical_services),
                      onPressed: () {
                        Get.defaultDialog(
                          title: "Add Prescription",
                          content: Column(
                            children: [
                              TextField(
                                  controller: controller.medicineNameController,
                                  decoration: const InputDecoration(labelText: "Medicine Name")),
                              TextField(
                                  controller: controller.dosageController,
                                  decoration: const InputDecoration(labelText: "Dosage")),
                              TextField(
                                  controller: controller.durationController,
                                  decoration: const InputDecoration(labelText: "Duration")),
                              TextField(
                                  controller: controller.prescriptionNotesController,
                                  decoration: const InputDecoration(labelText: "Notes")),
                            ],
                          ),
                          textConfirm: "Submit",
                          onConfirm: () {
                            controller.submitPrescription(queue.appointmentId);
                            Get.back();
                          },
                          textCancel: "Cancel",
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.report),
                      onPressed: () {
                        Get.defaultDialog(
                          title: "Add Report",
                          content: Column(
                            children: [
                              TextField(
                                  controller: controller.diagnosisController,
                                  decoration: const InputDecoration(labelText: "Diagnosis")),
                              TextField(
                                  controller: controller.testController,
                                  decoration: const InputDecoration(labelText: "Test Recommended")),
                              TextField(
                                  controller: controller.remarksController,
                                  decoration: const InputDecoration(labelText: "Remarks")),
                            ],
                          ),
                          textConfirm: "Submit",
                          onConfirm: () {
                            controller.submitReport(appointmentId: queue.appointmentId);
                            Get.back();
                          },
                          textCancel: "Cancel",
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}