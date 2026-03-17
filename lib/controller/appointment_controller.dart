import 'dart:math';

import 'package:get/get.dart';
import '../model/appoint_model.dart';
import '../services/appointment_services.dart';

class AppointmentController extends GetxController {
  AppointmentServices services = AppointmentServices();

  var isLoading = false.obs;
  var appointmentList = <AppointmentModel>[].obs;
  var singleAppointment = Rx<AppointmentModel?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchAppointments();
  }


  Future<void> createAppointment(String date, String timeSlot) async {
    try {
      isLoading(true);

      AppointmentModel appointment = AppointmentModel(
        appointmentDate: date,
        timeSlot: timeSlot,
      );

      await services.createAppointment(appointment);

      await fetchAppointments();

      Get.snackbar("Success", "Appointment created");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchAppointments() async {
    try {
      isLoading(true);

      var data = await services.getMyAppointments();
      appointmentList.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> getAppointmentById(int id) async{
    try{
      isLoading(true);

      var body = await services.getAppointmentById(id);

      singleAppointment.value = body;

      print(singleAppointment.value);

  }
  catch(e){
      Get.snackbar("Error", e.toString());
  }
  finally{
    isLoading(false);
  }
  }
}