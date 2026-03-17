import 'package:clinik/view/patient_pages/my_prescription.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/appointment_controller.dart';

class AppointmentView extends StatelessWidget {
  AppointmentController controller = Get.put(AppointmentController());

  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    controller.fetchAppointments();

    return Scaffold(
      appBar: AppBar(title: Text("Appointments")),

      body: Column(
        children: [

          TextField(
            controller: dateController,
            decoration: InputDecoration(labelText: "Date (YYYY-MM-DD)"),
          ),

          TextField(
            controller: timeController,
            decoration: InputDecoration(labelText: "Time Slot"),
          ),

          ElevatedButton(
            onPressed: () {
              controller.createAppointment(
                dateController.text,
                timeController.text,
              );
            },
            child: Text("Book Appointment"),
          ),

          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              return ListView.builder(
                itemCount: controller.appointmentList.length,
                itemBuilder: (context, index) {
                  var apppointment = controller.appointmentList[index];

                  print(apppointment.queueEntry?.status);

                  return ListTile(
                    title: Text(apppointment.appointmentDate),
                    subtitle: Text("${apppointment.timeSlot} & token : ${apppointment.queueEntry?.tokenNumber}"),
                    trailing: Text(apppointment.queueEntry?.status ?? ""),
                    onTap: () {
                      controller.getAppointmentById(apppointment.id!);
                      Get.to(() => MyPrescription());
                    },
                  );
                },
              );
            }),
          )
        ],
      ),
    );
  }
}