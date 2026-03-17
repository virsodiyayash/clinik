import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/appointment_controller.dart';

class MyPrescription extends StatelessWidget {
  MyPrescription({super.key});

  final AppointmentController controller = Get.find<AppointmentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Prescription"),
        backgroundColor: Colors.blue,
      ),
      body: Obx(
            () {
          final appointment = controller.singleAppointment.value;
          if (appointment == null) {
            return Center(child: Text("No appointment found"));
          }

          return Card(
            margin: EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text("Appointment Date: ${appointment.appointmentDate}"),
                  subtitle: Text("Time Slot: ${appointment.timeSlot}"),
                ),
                if (appointment.status != null)
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Status: ${appointment.status}"),
                  ),
                if (appointment.queueEntry != null)
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Queue Number: ${appointment.queueEntry!.queueDate}"),
                  ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if ((appointment.queueEntry?.prescription?.isEmpty ?? true) &&
                        (appointment.queueEntry?.report?.isEmpty ?? true))
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          "No prescription or report has been added till now",
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      )
                    else ...[
                      ListTile(
                        title: Text(
                          "Prescription: ${appointment.queueEntry?.prescription ?? ""}",
                        ),
                      ),
                      ListTile(
                        title: Text(
                          "Report: ${appointment.queueEntry?.report ?? ""}",
                        ),
                      ),
                    ],
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}